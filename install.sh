#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Tyler Medlin
# SPDX-License-Identifier: Apache-2.0
#
# Creates a new project from ymir-project-template:
#
#   curl -fsSL https://raw.githubusercontent.com/tyler-w-medlin/ymir-project-template/main/install.sh | bash -s -- <project-slug> [--setup]
#
# Invariants:
# - Everything runs from main, called on the last line, so a truncated download runs nothing.
# - Never writes into an existing path: the project is always a new directory named by the slug.
# - The template is fetched by commit sha, and that sha is written into the project's NOTICE,
#   so a project records exactly which template it started from.
# - Symlinks in template/ (CLAUDE.md, .claude/commands) arrive as symlinks: tar, cp -P, and mv
#   all preserve them. Never switch to a copy that dereferences.
# - No prompts: under curl | bash, stdin is the pipe. Project details are gathered by the agent
#   in BOOTSTRAP.md, not here.
#
# Environment:
#   YMIR_REPO    GitHub owner/name (default: tyler-w-medlin/ymir-project-template)
#   YMIR_REF     branch, tag, or sha to install from (default: main)
#   YMIR_SOURCE  path to a local checkout to install from instead of GitHub (used by the tests)
set -euo pipefail

YMIR_REPO="${YMIR_REPO:-tyler-w-medlin/ymir-project-template}"
YMIR_REF="${YMIR_REF:-main}"
YMIR_SOURCE="${YMIR_SOURCE:-}"

# Global, not local to main, so the EXIT trap can still see it after main returns.
work=""
cleanup() { [[ -z "$work" ]] || rm -rf "$work"; }

usage() {
  cat <<EOF
Usage: install.sh <project-slug> [--setup]

Creates ./<project-slug> from ymir-project-template and initialises a git repo in it.

  --setup   run the project's ./setup.sh afterwards (macOS; installs Homebrew packages)
  -h        show this help
EOF
}

die() { printf 'error: %s\n' "$1" >&2; exit 1; }
say() { printf '==> %s\n' "$1"; }

require() {
  local cmd
  for cmd in "$@"; do
    command -v "$cmd" >/dev/null 2>&1 || die "$cmd is required but not installed"
  done
}

# Prints the full commit sha that YMIR_REF points to.
resolve_sha() {
  if [[ -n "$YMIR_SOURCE" ]]; then
    git -C "$YMIR_SOURCE" rev-parse HEAD
  else
    curl -fsSL -H 'Accept: application/vnd.github.sha' \
      "https://api.github.com/repos/$YMIR_REPO/commits/$YMIR_REF"
  fi
}

# fetch_template <sha> <dest>: puts the template/ directory at <dest>.
fetch_template() {
  local sha="$1" dest="$2"
  if [[ -n "$YMIR_SOURCE" ]]; then
    [[ -d "$YMIR_SOURCE/template" ]] || die "$YMIR_SOURCE has no template/ directory"
    cp -RP "$YMIR_SOURCE/template" "$dest"
  else
    local unpack="$dest.unpack"
    mkdir "$unpack"
    curl -fsSL "https://codeload.github.com/$YMIR_REPO/tar.gz/$sha" | tar -xzf - -C "$unpack"
    local src=("$unpack"/*/template)
    [[ -d "${src[0]}" ]] || die "the downloaded archive has no template/ directory"
    mv "${src[0]}" "$dest"
  fi
}

# record_commit <dir> <sha>: fills the {{YMIR_COMMIT}} placeholder in <dir>/NOTICE.
record_commit() {
  local notice="$1/NOTICE" sha="$2"
  [[ -f "$notice" ]] || die "the template has no NOTICE"
  grep -q '{{YMIR_COMMIT}}' "$notice" || die "the template NOTICE has no {{YMIR_COMMIT}} placeholder"
  sed "s/{{YMIR_COMMIT}}/$sha/g" "$notice" >"$notice.tmp"
  mv "$notice.tmp" "$notice"
}

main() {
  local slug="" run_setup=0 arg
  for arg in "$@"; do
    case "$arg" in
      --setup) run_setup=1 ;;
      -h | --help) usage; exit 0 ;;
      -*) usage >&2; die "unknown option: $arg" ;;
      *)
        [[ -z "$slug" ]] || die "give exactly one project slug"
        slug="$arg"
        ;;
    esac
  done
  [[ -n "$slug" ]] || { usage >&2; exit 1; }
  [[ "$slug" != */* ]] || die "the project slug is a directory name, not a path: $slug"
  [[ ! -e "$slug" && ! -L "$slug" ]] || die "$slug already exists"

  require git tar sed
  [[ -n "$YMIR_SOURCE" ]] || require curl

  say "Resolving $YMIR_REPO@$YMIR_REF"
  local sha
  sha="$(resolve_sha)" || die "could not resolve $YMIR_REF"
  [[ "$sha" =~ ^[0-9a-f]{40}$ ]] || die "unexpected commit id: $sha"

  # Work beside the target, so the final mv is a rename on the same filesystem.
  trap cleanup EXIT
  work="$(mktemp -d ./.ymir-install.XXXXXX)"

  say "Fetching template at ${sha:0:12}"
  fetch_template "$sha" "$work/template"
  record_commit "$work/template" "$sha"
  mv "$work/template" "$slug"

  say "Initialising git in $slug"
  git -C "$slug" init -q
  git -C "$slug" symbolic-ref HEAD refs/heads/main

  if ((run_setup)); then
    say "Running setup.sh"
    # Give setup.sh the terminal, not the curl pipe, so the Homebrew installer can prompt.
    if (exec </dev/tty) 2>/dev/null; then
      (cd "$slug" && ./setup.sh </dev/tty)
    else
      (cd "$slug" && ./setup.sh)
    fi
  fi

  cat <<EOF

Created $slug from ymir-project-template (${sha:0:12}).

Next:
  cd $slug
EOF
  ((run_setup)) || echo "  ./setup.sh"
  echo "  Open an agent session there. It will walk you through BOOTSTRAP.md."
}

main "$@"
