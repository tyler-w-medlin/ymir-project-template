# ymir-project-template

This repo is Ymir itself: the template, and the installer that creates projects from it. It is not a project made from the template.

**Never follow `template/BOOTSTRAP.md` here.** It is for a project created by `install.sh`, not for this repo. The same goes for the placeholders in `template/` (`{{PROJECT_NAME}}`, `{{YMIR_COMMIT}}`, …): they're filled in at install or bootstrap, and stay as placeholders here.

## Layout

| Path | What it is |
|---|---|
| `template/` | The product. Copied as-is into every new project by `install.sh`. |
| `install.sh` | The installer behind `curl … \| bash`. Its invariants are in its header comment. |
| `tests/` | Tests for `install.sh`, run by `task test`. |
| `README.md` | For people: what Ymir is and how to start a project. |
| `LICENSE`, `LICENSES/`, `NOTICE`, `REUSE.toml` | Ymir's own licensing. `template/` has its own copies, for the projects it creates. |

## Rules

- **Docs describe the current state.** This repo keeps no ADRs or changelog. When something changes, update `README.md`, this file, or the file's header comment in the same change.
- **Editing inside `template/`** follows the template's own rules, as a project created from it would: read `template/docs/writing-guide.md` and `template/decisions/DD-01-documentation-homes.md` first. The template's ADRs (DD-01 to DD-03) are decisions for the projects it creates, not for this repo.
- **Paths in `template/` are written as a created project sees them**: `docs/development.md`, not `template/docs/development.md`.
- **Keep the agent links as symlinks:** `CLAUDE.md` → `AGENTS.md`, here and in `template/`, and `template/.claude/commands` → `../prompts`.
- **A new placeholder in `template/`** is filled in by `install.sh` or by a step of `template/BOOTSTRAP.md`, never left to chance.
- **A change to `install.sh`** comes with a test in `tests/`. `task lint` and `task test` pass before a change is finished.
- **Every file declares its license** ([REUSE](https://reuse.software)): an SPDX header in code and config, or an entry in the nearest `REUSE.toml` for Markdown. Files under `template/` go in `template/REUSE.toml`.

## Commands

```bash
brew bundle    # go-task, reuse, shellcheck
task lint      # shellcheck and reuse lint
task test      # install from this checkout into a temp dir and check the result
```
