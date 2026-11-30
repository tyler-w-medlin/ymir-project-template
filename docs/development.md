# Development

How code is written, checked, and run in this repo, from the first line on (DD-02).

## Phases

| Phase | What happens | Code allowed |
|---|---|---|
| **Design** | Conversation, ADRs, *Planned* docs | Spikes only, outside the main source tree, deleted or rewritten once answered |
| **Build** | Implementation, with docs updated in the same change | Yes, under the rules below |

The project moves from design to build when the foundation gate is passed (DD-02 decision 1).

## The foundation gate

No feature code is written until each of these has a `Decided` ADR (DD-02 decision 2):

| Foundation decision | Covers |
|---|---|
| **Stack** | Languages, frameworks, and supported runtime or platform versions |
| **Testing and linting** | Test frameworks, linters, formatters, and the type checker |
| **Infrastructure** | Where it runs, the environments, CI, and how a build reaches each environment |

Each is an Open row in [`decisions/README.md`](../decisions/README.md) until its ADR is written. An agent asked to write feature code before they're decided says so, and offers to work on the open decision instead.

The first build ticket implements them: the project skeleton, real `lint` and `test` tasks, CI running both, and `setup.sh` installing everything.

## Tests

- A change that adds or alters behaviour adds or alters its tests in the same change.
- `task test` runs every suite in the repo.
- A test describes what the code should do, taken from the docs and the ticket, not from what the code happens to do.
- A bug fix starts with a test that fails without the fix.

(DD-02 decision 3.)

## Linting

- `task lint` runs every linter, formatter check, and type check in the repo.
- A lint failure means the code is wrong, not the config. Never add a disable comment, or widen an override, to get past one without the developer's agreement. Never cite existing code as precedent for a violation.
- A rule a tool can check is encoded in a lint config rather than left as prose. Each custom rule has a test that proves it fires where it should, and only there.
- A lint rule change updates its test in the same change.

(DD-02 decision 3.)

## Build orchestration

- Every command a developer or CI runs is a task in `Taskfile.yaml` (go-task). A new command becomes a task, not a README step.
- The root `Taskfile.yaml` always has `setup`, `lint`, and `test`. `lint` and `test` run everything.
- A sub-project has its own `Taskfile.yaml`, included into the root under its namespace (`task <namespace>:<task>`).
- Before code exists, `test` prints that there's nothing to check, and `lint` runs only the license check. The first build ticket adds the rest.

(DD-02 decision 4.)

## Machine setup

- `./setup.sh` takes a fresh macOS machine to one that can run `task lint` and `task test`.
- Tools come from `Brewfile` where Homebrew has them. `setup.sh` handles the rest.
- Running it again is always safe: every step checks before it acts.
- It ends by listing anything it can't automate, such as secrets handed over in person.
- A change that needs a new tool, a version bump, or a configuration step changes `setup.sh` or `Brewfile` in the same change.

(DD-02 decisions 5 and 6.)

## Licensing

- Every file declares its copyright and license, following the [REUSE specification](https://reuse.software). `task lint:license` (`reuse lint`) checks it, and `task lint` runs it.
- **Code and config files** carry an SPDX header in their comment syntax:
  <!-- REUSE-IgnoreStart -->
  ```
  # SPDX-FileCopyrightText: <year> <holder>
  # SPDX-License-Identifier: <license>
  ```
  <!-- REUSE-IgnoreEnd -->
- **Example SPDX tags in docs** go between `REUSE-IgnoreStart` and `REUSE-IgnoreEnd` comments, as above. Otherwise `reuse lint` reads them as the file's own license.
- **Markdown and files that can't hold a comment** are covered by `REUSE.toml`, not by headers. Docs get rewritten as the project grows, and a header would keep a stale holder or license on them.
- **Material from ymir-project-template** stays under its licenses: Apache 2.0 for code and config, CC BY 4.0 for documentation. `REUSE.toml` lists those files exactly, and `NOTICE` credits the template. Keep `NOTICE`, and keep the template's copyright line in any header it put there. Add your own copyright line beside it when you change the file.
- The project's own license, its holder, and whether REUSE is kept are DD-04. Full license texts live in `LICENSES/`, and the root `LICENSE` is a copy of the project's main license so the repo host detects it.

## Commands

| Command | Does |
|---|---|
| `./setup.sh` | Sets up this machine |
| `task` | Lists every task |
| `task lint` | Runs every linter and type check, and the license check |
| `task lint:license` | Checks every file declares its license and copyright (`reuse lint`) |
| `task test` | Runs every test suite |

Tasks are added to this table as they're added to `Taskfile.yaml`.
