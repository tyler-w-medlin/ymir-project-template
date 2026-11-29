# DD-02 — Engineering baseline: the foundation gate, tests, linting, go-task, and `setup.sh`

| | |
|---|---|
| **Status** | Decided |
| **Date** | {{BOOTSTRAP_DATE}} |
| **Weight** | 🟡 |
| **Related** | DD-01 (documentation homes), DD-03 (work tracking) |

## Context

Projects built with an LLM agent can produce a lot of code quickly. Without a baseline, early code ends up fixing the choices that should have been decided first: the stack, how it's tested, and where it runs. Tests and linting added after the fact have to fight the code they're meant to check. A new machine, or a new collaborator, ends up rebuilding the environment from scattered README steps.

These are the same problems in every project, so the answers are decided once, here, before the project's own decisions start.

## Decisions

### 1. Two phases: design, then build

A project starts in design: conversation, ADRs, and *Planned* docs, with no feature code. It moves to build once the foundation gate (decision 2) is passed. Spikes to answer a design question are allowed in design. They live outside the main source tree, and are deleted or rewritten once the question is answered.

### 2. The foundation gate comes before feature code

No feature code is written until these are decided, each in an ADR:

- **The stack:** languages, frameworks, and the runtime or platform versions supported.
- **Testing and linting:** the test frameworks, the linters and formatters, and the type checker if the language has one.
- **Infrastructure:** where it runs, the environments, CI, and how a build reaches each environment. "Runs only on a developer's device" is a valid answer, as long as it is recorded.

The gate is the decisions, not their implementation. The first build work implements them: the project skeleton, `task lint`, `task test`, CI, and `setup.sh` installing all of it.

### 3. Every code change has tests, and passes lint

From the first line of code:

- a change that adds or alters behaviour adds or alters its tests in the same change;
- `task lint` and `task test` pass before a change is finished, and CI runs both;
- a lint rule that the code fails is the code's problem. A rule is disabled or narrowed only with the developer's agreement, never as a way to get a change through;
- a rule a tool can check is encoded in a lint config, with a test that proves it fires, rather than left as prose in a doc.

### 4. Commands run through go-task

`Taskfile.yaml` at the repo root is the single entry point for every command a developer or CI runs. `task lint` and `task test` always exist and run everything. A sub-project has its own `Taskfile.yaml`, included into the root under a namespace. A project may choose a different orchestrator by its own ADR, which supersedes this decision for that project.

### 5. `setup.sh` sets up a developer machine, and is kept current

`setup.sh` at the repo root takes a fresh machine to one that can run `task lint` and `task test`:

- it installs every tool the project needs, through `Brewfile` where Homebrew has it;
- it is idempotent, so re-running it is always safe;
- it prints what it did, and what's left that it can't automate, such as secrets distributed by hand;
- a change that needs a new tool, version, or configuration changes `setup.sh` in the same change.

### 6. macOS is the assumed developer platform

`setup.sh` targets macOS with Homebrew. Another platform is added by an ADR when a developer needs it.

## Options considered

### Let the stack emerge from early code — rejected

The first agent-written code picks a stack implicitly, usually the agent's habit rather than the project's needs. It's then rewritten, or kept because it exists.

### Add tests and linting once the code settles — rejected

The code never settles. Retrofitted tests describe what the code does, not what it should do, and a linter turned on late reports hundreds of findings that get suppressed as a batch.

### Make, npm scripts, or the language's own runner as the default — rejected

Make's syntax and implicit rules trip up both people and agents. Language runners don't span a repo with more than one language. go-task is a single binary, written in readable YAML, with namespaced includes for sub-projects. A project whose whole stack has a strong native runner can still choose it (decision 4).

### A README section instead of `setup.sh` — rejected

Prose steps go stale without anyone noticing, and every reader runs them a little differently. A script either works or fails.

### Dev containers or Nix instead of `setup.sh` — rejected as the default

They're more reproducible, but they're heavier, and a poor fit for native mobile and desktop toolchains, which need the host. A project can adopt one by ADR, and `setup.sh` then installs and enters it.

## Consequences

- Design can take as long as it needs, and the agent refuses feature code until the gate is passed.
- The first build ticket of every project is the skeleton, `task lint`, `task test`, CI, and `setup.sh`.
- Until code exists, `task lint` and `task test` report that there is nothing to check. Once code exists, they run real checks.
- `setup.sh` grows with the project, and a broken `setup.sh` is a defect like any other.
