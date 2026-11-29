# {{PROJECT_NAME}}

{{PROJECT_PITCH}}

> **If `BOOTSTRAP.md` exists, this repo has not been set up from the template yet.** Before anything else, tell the developer and follow `BOOTSTRAP.md` with them.

The project is pre-implementation. The design is in `docs/`, and each section is marked *Planned* until it is built.

## Repo Structure

```
{{PROJECT_SLUG}}/
├── AGENTS.md              # This file. CLAUDE.md is a symlink to it (DD-01 decision 7)
├── README.md              # For people: what the project is, and where to start
├── docs/                  # The design: what the system is (README.md is the index)
├── decisions/             # Architecture Decision Records and the index of every decision, decided or open
├── prompts/               # Workflows an agent follows on request (see Workflows)
├── .claude/commands       # Symlink to prompts/, so Claude Code offers them as slash commands
├── Taskfile.yaml          # Build orchestration: setup, lint, test (DD-02 decision 4)
├── Brewfile               # Homebrew packages setup.sh installs
├── setup.sh               # Sets up a developer machine; kept current as the project grows (DD-02 decision 5)
├── LICENSE                # The project's main license, for the repo host to detect
├── LICENSES/              # Full text of every license used in the repo
├── NOTICE                 # Copyright, and credit to ymir-project-template
└── REUSE.toml             # License and copyright for files without an SPDX header
```

Code directories are added here as the foundation decisions land ([Development § The foundation gate](docs/development.md#the-foundation-gate)).

## Tech Stack

| Layer | Tech |
|---|---|
| Build orchestration | go-task (`Taskfile.yaml`) (DD-02 decision 4) |
| Machine setup | `setup.sh` + `Brewfile`, macOS |
| License compliance | REUSE (`reuse lint`, via `task lint:license`) |

Every other layer is open until its foundation decision is made. See the Open table in `decisions/README.md`.

## Required Reading

Read the relevant doc **in full** before working in any of these areas. Do not infer a rule from existing code: where code and a doc disagree, the doc is right and the code is a defect to report.

| Before touching… | Read first |
|---|---|
| Anything, for the first time in a session | `docs/vision.md` and `docs/glossary.md` |
| Any code, test, lint config, `Taskfile.yaml`, `Brewfile`, or `setup.sh` | `docs/development.md` |
| Adding a file, or `LICENSE`, `LICENSES/`, `NOTICE`, or `REUSE.toml` | `docs/development.md` § *Licensing* |
| A ticket, a handoff, or a `TODO` | `docs/work-tracking.md` |
| Any architectural change with a recorded decision | `decisions/README.md` and the relevant `decisions/DD-NN-*.md` |
| Writing or moving documentation: a doc page, `AGENTS.md`, an ADR, or a doc comment | `decisions/DD-01-documentation-homes.md` and `docs/writing-guide.md` |

## Where the Rules Live

Each rule has one home (DD-01). This table points to it and does not restate it.

| Rule | Home |
|---|---|
| No feature code before the foundation decisions are made (DD-02 decision 2) | [Development § The foundation gate](docs/development.md#the-foundation-gate) |
| Code changes come with tests, and `task lint` and `task test` pass (DD-02 decision 3) | [Development § Tests](docs/development.md#tests) and [§ Linting](docs/development.md#linting) |
| A lint failure means the code is wrong: never disable a rule to get past it without the developer's agreement | [Development § Linting](docs/development.md#linting) |
| Every tool a developer needs is installed by `setup.sh`, changed in the same change that needs it (DD-02 decision 5) | [Development § Machine setup](docs/development.md#machine-setup) |
| Commands go through `task`; a new command is a task, not a README step (DD-02 decision 4) | [Development § Build orchestration](docs/development.md#build-orchestration) |
| A new code or config file gets an SPDX header; Markdown is covered by `REUSE.toml`; never drop the template's copyright lines or `NOTICE` | [Development § Licensing](docs/development.md#licensing) |
| A ticket's description is its current scope; a change to it gets a dated Changes line, shown to the developer first | [Work Tracking § Changing a ticket](docs/work-tracking.md#changing-a-ticket) |
| A `TODO` always names a ticket: `TODO(XXX-N)` | [Work Tracking § Tickets](docs/work-tracking.md#tickets) |
| Use the glossary's terms in docs, code, and UI | [Glossary](docs/glossary.md) |

## Documentation

Each kind of documentation has exactly one home, and every other surface links to it rather than restating it (DD-01):

- **Why** a decision was made lives only in its ADR. Elsewhere, cite `DD-NN decision N`.
- **A rule several parts of the system must agree on** lives in one section of one page in `docs/`.
- **What one file must keep true** lives in that file's doc comment.
- **Open work** lives in the work tracker. In code and docs it appears only as `TODO(XXX-N)`.

A behaviour change updates that home in the same change.

**Docs describe the system as designed and then as built.** Until code exists, each docs section is marked *Planned*. The change that builds a section removes its marker. Before the first release there is nothing to stay backwards-compatible with and no history worth narrating. A comment never says what the code used to do or what changed. Cite an ADR as `DD-NN` or `DD-NN decision N`, never a plan phase or a task id. Future work is a `TODO(XXX-N)` naming its ticket. A `TODO` without a ticket slug is not allowed.

## Work Tracking

| | |
|---|---|
| **Tracker** | {{TRACKER_NAME}} |
| **Access** | {{TRACKER_ACCESS}} |
| **Workspace** | {{TRACKER_WORKSPACE}} |
| **Projects** | {{TRACKER_PROJECTS}} |

How tickets are written, handed off, and changed is [Work Tracking](docs/work-tracking.md). If the tracker can't be reached from this session, don't guess at a ticket's contents. Ask for the ticket text, and give the developer any comment or new ticket to post themselves.

**Keep context small.** Never list every ticket in a project. Find related work through a ticket's relations and comments, and through search with a small limit.

**Confirm before destroying or rewriting.** Get the developer's explicit go-ahead in this conversation before you:

- delete a ticket, comment, label, or relation, or edit someone else's comment;
- rewrite a ticket's title or description, or move a ticket;
- delete an ADR, or change a `Decided` ADR beyond an error correction or a supersession mark;
- remove a docs section.

Show the exact change first.

## Workflows

When the developer asks for one of these, read the prompt and follow it.

| Ask | Prompt |
|---|---|
| "Capture this" — turn what was settled in conversation into ADRs and docs | `prompts/capture.md` |
| Write one ADR | `prompts/adr.md` |
| Record an open question | `prompts/open-question.md` |
| Write a ticket | `prompts/ticket.md` |
| Post a handoff | `prompts/handoff.md` |
| Audit the docs for copies and drift | `prompts/doc-audit.md` |

## Quick Start

```bash
./setup.sh     # set up this machine (safe to re-run)
task           # list tasks
task lint      # every linter and type check
task test      # every test suite
```
