# DD-01 — One home for each kind of documentation

| | |
|---|---|
| **Status** | Decided |
| **Date** | {{BOOTSTRAP_DATE}} |
| **Weight** | 🟡 |
| **Related** | DD-02 (engineering baseline), DD-03 (work tracking) |

## Context

Documentation tends to be duplicated. A rule gets written out in full in an ADR, the agent guide, a design page, and a doc comment. Each copy is accurate when it is written. Every later change then has to find every copy, and any copy it misses becomes a contradiction that people and LLM agents both read as authoritative.

A new project starts with no documentation debt. Setting the homes before there is anything to duplicate is far cheaper than consolidating later.

Two kinds of reader use these surfaces differently:

- **LLM agents** load the agent guide and the files they edit. Context is costly, so they need short, local rules with an unambiguous pointer to the authority.
- **People** read `docs/` and the ADRs. They need readable pages without fragments of the same rule scattered across them.

## Decisions

### 1. Each kind of information has exactly one home

| Kind | Home | Everywhere else |
|---|---|---|
| **Why**: rationale, options weighed, rejected alternatives, accepted consequences | The ADR in `decisions/` | Cite `DD-NN decision N`. Never restate the reasoning. |
| **Decision index and status** | `decisions/README.md` | One-line outcome per decision. No amendment history. |
| **Purpose**: the problem, users, goals, non-goals | `docs/vision.md` | Link. |
| **Terms** | `docs/glossary.md` | Use the term. Don't redefine it. |
| **Cross-cutting rule**: a behaviour more than one part of the system must agree on | One section of one page in `docs/`, under a heading that gives it a stable anchor | Link to the section. |
| **An interface's contract**: an API, a schema, a file format | The code that defines it, wherever it can generate its own reference; otherwise one `docs/` page | Link. No hand-written second copy. |
| **Local invariants**: what a reader of one file needs to change it safely | That file's doc comment | `docs/` links to the file and doesn't copy the detail. |
| **Agent guardrails** | `AGENTS.md`: imperative rules of one or two lines, each ending in a link to its home | — |
| **Progress, plans, open work** | The work tracker (DD-03) | Docs describe the system as designed or built. A gap is a `TODO(XXX-N)` where it applies, or a *Planned* marker on a docs section. |

**A copy is anything that could disagree with its home.** Naming a rule and linking to it isn't a copy. Restating its conditions, its exceptions, or its reasons is.

### 2. Doc comments hold what is local, and cite what is not

A doc comment answers "what must I know to change this file safely?" That covers the invariants the file maintains, the reasons its control flow has the shape it does, and the mistakes a reasonable edit would make there. When the answer depends on a system-wide rule, the comment names the rule and cites its ADR decision or `docs/` section. It doesn't restate the rule.

**Every invariant a file enforces keeps a one-line reason, even when the full argument lives in an ADR.** An agent editing the file may never follow the citation, and an invariant stated without its reason looks like an accident that is safe to "fix". The reason is a sentence, not the argument.

A doc comment describes the code as written: no history and no plan identifiers. Future work is a `TODO(XXX-N)`.

### 3. The decision index lives with the decisions

`decisions/README.md` indexes every DD id, decided or open. A decided entry has its status, whether it is documented, a one-line outcome, and a link. An **open** entry has its question and the ticket that owns writing it.

### 4. Open decisions have no file

Constraints gathered before an ADR exists live in the ticket that owns it, not in a stub ADR file. A file with status `Open` reads like a decision to an agent that finds it, and while a question is open its inputs keep changing.

### 5. Documentation changes with the work

Documentation is never a trailing ticket. A change that alters behaviour updates the rule's single home in the same change, plus the ADR if a decision changed. It changes an `AGENTS.md` line only if that line's one-sentence summary is no longer true.

### 6. `docs/` is plain Markdown

The design lives in plain Markdown under `docs/`, read in the repo. Links between pages are relative paths, and section links use the heading anchor the repo host generates. A documentation site can be added later by its own ADR without moving any content's home.

### 7. `AGENTS.md` is the agent guide, and `CLAUDE.md` is a symlink to it

The agent guide is `AGENTS.md`, the name most agent tools read. `CLAUDE.md` is a committed symlink to it for tools that read that name, and `setup.sh` recreates it if it's missing. When the repo grows sub-projects, each gets its own `AGENTS.md` and `CLAUDE.md` symlink, structured as [Writing Guide § A sub-project's `AGENTS.md`](../docs/writing-guide.md#a-sub-projects-agentsmd) describes.

## Options considered

### The agent guide as the home for system rules — rejected

Agents pay for every line of it on every task, whether or not the task touches the rule. People don't read it, so the design pages would restate it anyway. A long guide is also where a contradiction is easiest to skim past.

### A documentation site from the start — rejected

A site generator adds a build, a deploy, and its own tooling to a project that may have no code yet. Plain Markdown renders in the repo host and in every editor.

### Doc comments as the only home for every rule — rejected

A cross-cutting rule is enforced in several files. No single file owns it, and people don't navigate a design through source files.

### Stub ADR files for open decisions — rejected

See decision 4.

### `CLAUDE.md` as the guide, with other names symlinked to it — rejected

It ties the canonical file to one vendor. `AGENTS.md` is the name shared across tools.

### Separate guides per agent tool — rejected

They would be copies, and they would drift.

## Consequences

- `AGENTS.md` stays short: each rule is one or two lines that end in a link.
- The *Required Reading* table in `AGENTS.md` maps each area to the page that holds its rules. When a rule moves, the table changes with it.
- Without link checking, a renamed heading can break a link silently. Renaming a heading that other pages link to is treated as a link change, and its links are updated in the same change. The doc audit (`prompts/doc-audit.md`) checks links.
- Tools that can't follow symlinks (rare, mostly on Windows checkouts) read `AGENTS.md` directly.
