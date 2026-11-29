# Design Decisions

Architecture Decision Records, and the index of every design decision, decided or open.

## Relationship to `docs/`

| | `decisions/` | `docs/` |
|---|---|---|
| Records | **Why**: options weighed, alternatives rejected, consequences accepted | **What**: the resulting design of the system |
| Audience | Whoever is making or revisiting the decision | Whoever is working in the code today |
| Lifecycle | Churns heavily while open; frozen once `Decided` | Updated when the decision lands in code |

The index below has two status columns. **Decided** means the ADR is written and its consequences are understood. **Documented** means the **outcome** is in its permanent home: the `docs/` section, doc comment, or `AGENTS.md` line that DD-01 assigns it. An ADR alone never satisfies **Documented**.

A decision is not finished until both are true.

**The ADR is the only home for depth.** An index row is one line: what was decided, and a link. Rationale, rejected options, and consequences live only in the ADR. Every other surface cites `DD-NN decision N` rather than restating them (DD-01).

## Convention

- Filename: `DD-NN-short-slug.md`. Start from [`_template.md`](_template.md).
- Header table: **Status**, **Date**, **Weight**, **Related**.
- Status is one of `Decided` or `Superseded by DD-NN`. An open decision has no file (see below).
- Weight is how costly the decision is to reverse:
  - 🔴 Reversing it changes stored data, a contract between components, or what users see.
  - 🟡 Reversing it changes code across several areas, but no data.
  - 🟢 Reversing it is local and cheap.
- Record rejected options and *why* they were rejected. That is the part that stops a settled decision being silently re-litigated later.
- Once `Decided`, edit only to correct errors or mark superseded. New thinking goes in a new record.
- **Open decisions** are an index row with the question and the ticket that owns writing the ADR. There is no stub file. Constraints gathered before the ADR is written live in that ticket (DD-01 decision 4). An open id is reserved, so a new decision takes the next unused number.
- **A new ADR adds or updates its index row in the same change.** The outcome is one sentence, with no amendment history.
- **Work that implements a decision updates the docs it invalidates, in the same change.** Documentation is never a trailing ticket. Where each kind of documentation lives is DD-01.

## Index

### Decided

| ID | Decision | Status | Documented | Outcome |
|---|---|---|---|---|
| DD-01 | [One home for each kind of documentation](DD-01-documentation-homes.md) | Decided | Yes | Each kind of documentation has exactly one home, and every other surface links to it; `AGENTS.md` is the agent guide, with `CLAUDE.md` a symlink to it. |
| DD-02 | [Engineering baseline: the foundation gate, tests, linting, go-task, and `setup.sh`](DD-02-engineering-baseline.md) | Decided | Yes | No feature code before the stack, test and lint tools, and infrastructure are decided; every code change has tests and passes lint; commands run through go-task; `setup.sh` sets up a machine and is kept current. |
| DD-03 | [Work is tracked in tickets](DD-03-work-tracking.md) | Decided | Yes | Work is tracked in a ticket tracker in one house format, the developer's own or a local one (Backlog.md by default), unless the developer explicitly opts out. |

### Open

| ID | Question | Owner |
|---|---|---|
