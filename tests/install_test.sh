#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Tyler Medlin
# SPDX-License-Identifier: Apache-2.0
#
# Tests install.sh by installing from this checkout (YMIR_SOURCE) into a temp directory.
#
# - The template is copied from the working tree, but the sha recorded is HEAD's,
#   so uncommitted template changes are tested and the NOTICE check still holds.
# - The GitHub download path isn't exercised here: it needs the network and a pushed commit.
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd)"
installer="$repo/install.sh"
sha="$(git -C "$repo" rev-parse HEAD)"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"

failures=0
pass() { printf '  ok   %s\n' "$1"; }
fail() { printf '  FAIL %s\n' "$1"; failures=$((failures + 1)); }
check() { # check <description> <command...>
  local desc="$1"; shift
  if "$@" >/dev/null 2>&1; then pass "$desc"; else fail "$desc"; fi
}
refuses() { # refuses <description> <installer args...>
  local desc="$1"; shift
  if YMIR_SOURCE="$repo" bash "$installer" "$@" >/dev/null 2>&1; then fail "$desc"; else pass "$desc"; fi
}

# NOTICE only: BOOTSTRAP.md names the placeholder on purpose, for a copy made without the installer.
no_placeholder_left() { ! grep -q '{{YMIR_COMMIT}}' demo/NOTICE; }
fresh_repo_on_main() {
  [[ "$(git -C demo symbolic-ref HEAD)" == refs/heads/main ]] && ! git -C demo rev-parse -q --verify HEAD
}
no_work_dir_left() {
  local left=(.ymir-install.*)
  [[ ! -e "${left[0]}" ]]
}

echo "install.sh"

if ! YMIR_SOURCE="$repo" bash "$installer" demo >install.log 2>&1; then
  cat install.log
  fail "installs into a new directory"
  exit 1
fi
pass "installs into a new directory"

check "copies every template file unchanged, except NOTICE" \
  diff -r --exclude=NOTICE --exclude=.git "$repo/template" demo
check "CLAUDE.md is a symlink to AGENTS.md" \
  test "$(readlink demo/CLAUDE.md)" = "AGENTS.md"
check ".claude/commands is a symlink to ../prompts" \
  test "$(readlink demo/.claude/commands)" = "../prompts"
check "records the template commit in NOTICE" \
  grep -q "at commit $sha," demo/NOTICE
check "leaves no {{YMIR_COMMIT}} placeholder in NOTICE" \
  no_placeholder_left
check "initialises git on main, with no commits" \
  fresh_repo_on_main
check "leaves no working directory behind" \
  no_work_dir_left
if command -v reuse >/dev/null 2>&1; then
  check "created project passes reuse lint" reuse --root demo lint
else
  echo "  skip created project passes reuse lint (reuse not installed)"
fi

refuses "refuses an existing directory" demo
refuses "refuses a path instead of a slug" nested/demo
refuses "refuses a missing slug"
refuses "refuses two slugs" one two
refuses "refuses an unknown option" demo2 --bogus
check "a refused install creates nothing" test ! -e demo2

if ((failures)); then
  printf '\n%d failed\n' "$failures"
  exit 1
fi
printf '\nall passed\n'
