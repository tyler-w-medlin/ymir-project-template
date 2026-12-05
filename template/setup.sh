#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Tyler Medlin
# SPDX-License-Identifier: Apache-2.0
#
# Sets up a macOS developer machine for this project (DD-02 decisions 5 and 6).
#
# Invariants:
# - Idempotent: every step checks before it acts, so re-running is always safe.
# - Every tool the project needs is installed here or by Brewfile; a change that
#   needs a new tool updates this script or Brewfile in the same change.
# - Anything that can't be automated is printed in the summary, never skipped silently.
set -euo pipefail

cd "$(dirname "$0")"

manual_steps=()

step() { printf '\n==> %s\n' "$1"; }
ok()   { printf '    ok: %s\n' "$1"; }
todo() { manual_steps+=("$1"); }

# --- Platform -----------------------------------------------------------------
step "Platform"
if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "    setup.sh supports macOS only (DD-02 decision 6)." >&2
  exit 1
fi
ok "macOS $(sw_vers -productVersion)"

# --- Homebrew -----------------------------------------------------------------
step "Homebrew"
if ! command -v brew >/dev/null 2>&1; then
  echo "    Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  # Apple Silicon installs to /opt/homebrew, which isn't on PATH until the shell profile is updated.
  if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
    todo "Add Homebrew to your shell profile: echo 'eval \"\$(/opt/homebrew/bin/brew shellenv)\"' >> ~/.zprofile"
  fi
fi
ok "$(brew --version | head -n1)"

# --- Brewfile -----------------------------------------------------------------
step "Brewfile packages"
if brew bundle check --file=Brewfile >/dev/null 2>&1; then
  ok "all installed"
else
  brew bundle install --file=Brewfile
  ok "installed"
fi

# --- Agent guide links (DD-01 decision 7) -------------------------------------
# Committed as symlinks; recreated here in case a checkout dropped them.
step "Agent guide links"
link() { # link <target> <path>
  local target="$1" path="$2"
  if [[ -L "$path" && "$(readlink "$path")" == "$target" ]]; then
    ok "$path -> $target"
  elif [[ -e "$path" && ! -L "$path" ]]; then
    # A checkout or copy that dropped the symlink leaves a plain copy of the
    # target. An identical copy is safe to replace; a changed one is left alone.
    if diff -rq "$path" "$(dirname "$path")/$target" >/dev/null 2>&1; then
      rm -rf "$path"
      ln -s "$target" "$path"
      ok "$path -> $target (replaced an identical copy)"
    else
      todo "$path exists, is not a symlink, and differs from $target; merge any changes into $target, delete $path, and re-run"
    fi
  else
    mkdir -p "$(dirname "$path")"
    ln -sfn "$target" "$path"
    ok "$path -> $target (created)"
  fi
}
link "AGENTS.md" "CLAUDE.md"
link "../prompts" ".claude/commands"

# --- License texts (docs/development.md#licensing) ----------------------------
# Checked, not fetched: license texts are committed, so a missing one is a repo defect.
step "License texts"
if [[ ! -f REUSE.toml ]]; then
  ok "REUSE not used in this project"
elif ! reuse lint >/dev/null 2>&1; then
  todo "task lint:license reports problems; missing license texts are fetched with: reuse download --all"
else
  ok "reuse lint passes"
fi

# --- Work tracker (DD-03) -----------------------------------------------------
# Bootstrap replaces this section with the tracker's check, or deletes the
# commented block if the tracker needs nothing beyond Brewfile.
step "Work tracker"
ok "nothing to set up"
# Backlog.md: replace the line above with this block, and enable it in Brewfile.
# if ! command -v backlog >/dev/null 2>&1; then
#   todo "backlog not found on PATH; check the Brewfile entry (brew info backlog-md)"
# elif [[ ! -f backlog/config.yml ]]; then
#   todo "Initialise the tracker: backlog init (BOOTSTRAP.md step 4 or docs/work-tracking.md#backlogmd)"
# else
#   ok "Backlog.md: backlog/config.yml found"
# fi

# --- Project toolchain (DD-02 decision 2) -------------------------------------
# The first build ticket adds the stack's toolchain, linters, and test runners here.
step "Project toolchain"
ok "nothing to set up yet"

# --- Summary ------------------------------------------------------------------
step "Done"
if ((${#manual_steps[@]})); then
  echo "    Left for you:"
  for s in "${manual_steps[@]}"; do echo "    - $s"; done
else
  echo "    Nothing left to do by hand."
fi
echo "    Next: task --list"
