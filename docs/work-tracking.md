# Work Tracking

How work is recorded in tickets (DD-03). The tracker this project uses, and its projects, are in `AGENTS.md` § *Work Tracking*.

## Tickets

- A ticket's slug is its project key and number: `{{TRACKER_SLUG_FORMAT}}`. That slug is what `TODO(...)` names.
- Every `TODO` in code or docs names a ticket: `TODO(XXX-N)`. A `TODO` without a slug isn't allowed.
- Every open decision's owner is a ticket (DD-03 decision 1).
- Related tickets are linked with a relation, or a **Related:** line where the tracker has no relations.

## Statuses

{{TRACKER_STATUSES}}

## Writing a ticket

**Title:** the area, then what the ticket delivers: `Area: what it delivers`. For example, "App-wide notices: one owned toast for messages to the user".

**Description:** bold section labels, in this order. A small ticket needs only *Context*, *Scope*, *Tests*, *Docs*, and *ADR*.

| Section | Holds |
|---|---|
| **Context** | Why the work is needed: what exists, what's missing, what goes wrong today. Name the tickets and ADRs it builds on. |
| **Scope** | What will be done, as bullets. Split by area when it spans several (e.g. **Scope — data**, **Scope — UI**). Include what is explicitly **Not changed**. |
| **Design** | For larger tickets: the agreed design, grouped under italic sub-headings. Once agreed, this is the ticket's only statement of design. |
| **Phases** | For multi-session tickets: numbered phases, each marked done as it lands, with what it changed. |
| **Out of scope** | What was considered and left out, and the ticket that takes it, if any. |
| **Tests** | The cases that prove it works, by suite. |
| **Docs** | Every doc, ADR, and `AGENTS.md` line the work updates (DD-01 decision 5). |
| **Working across sessions** | For multi-session tickets, this block, verbatim (see [Handoffs](#handoffs)). |
| **Changes** | Dated lines: `- YYYY-MM-DD: what changed in scope or design, and why.` |

Footer lines, as they apply:

```
**Blocked by:** XXX-N (why)
**Related:** XXX-N, XXX-N
**ADR:** DD-NN, DD-NN
```

The *Working across sessions* block:

```
**Working across sessions**
- Work goes phase by phase.
- When a decision changes, edit this description and add a dated line under Changes.
- At the end of each session, and whenever context runs low, post a handoff in the format of the first comment, and delete the previous handoff.
- A fresh session reads this description, the latest handoff, and the working tree's changes, then continues from "Next".
```

## Changing a ticket

- **The description is the ticket's current scope.** When scope or design is agreed or changed, edit the description so it reads as the current truth, and add a dated line under *Changes*. Comments never override the description for longer than one session.
- Show the developer the exact change before making it.
- Never rewrite a ticket's title or description, move it, or delete it without the developer's go-ahead in this conversation.

## Handoffs

A multi-session ticket's **first comment** is the handoff format. At the end of each session, and whenever context runs low, post a handoff in that format. Once a new handoff is posted, delete the previous one, with the developer's go-ahead.

```
**Handoff — YYYY-MM-DD — Phase N**
- **Branch / last commit:** `branch-name` @ `abc1234` (or "uncommitted")
- **Done this session:** files and what changed
- **In progress:** what is half-done, and where it stops
- **Next:** the first concrete step for the next session
- **Decisions made:** anything agreed beyond the description, with its reason
- **Open questions:** for the developer
- **Checks:** `task lint` / `task test`, as last run (passing, failing, not run)
```

A mistake in a posted handoff is fixed with a short **Correction to the handoff (YYYY-MM-DD):** comment, until the next handoff replaces both.

**In a tracker without comments**, the handoff format and the latest handoff are the last two sections of the ticket body, under `## Handoff format` and `## Handoff`. Each new handoff replaces the old one. Backlog.md has comments but can't delete them, so it keeps its handoff elsewhere ([Backlog.md § Handoffs](#handoffs-in-backlogmd)).

## Backlog.md

How the house format maps onto Backlog.md (DD-03 decision 3).

<!-- template: BOOTSTRAP.md step 4 keeps this section, without this comment, when the project uses Backlog.md, and deletes it otherwise. -->

### Using the tool

- **Change tickets only through the `backlog` CLI or its MCP server.** Reading `backlog/tasks/*.md` directly is fine; editing it isn't, because the commands keep metadata and relations intact.
- Backlog.md's own guide (`backlog instructions overview`, or `backlog://workflow/overview` over MCP) covers how to use the tool. Where it differs from this page on how tickets are written, handed off, or changed, this page wins (DD-03 decision 5).
- Backlog.md's decision records (`backlog decision`, `backlog/decisions/`) and documents (`backlog doc`, `backlog/docs/`) are never used: decisions live in `decisions/` and docs in `docs/` (DD-01).
- Archiving a ticket counts as moving it, and needs the developer's go-ahead like deleting does.
- **Drafts** (`backlog/drafts/`) hold ideas not yet shaped. A draft becomes a ticket only when it's decided to do it.
- **Shell quoting** (bash or zsh): pass a multi-line description as `$'…'`, with `\n` for a new line and `\'` for an apostrophe. Pass `--ac` and `--dod` values in single quotes, so backticks in them aren't run.

### Sections in Backlog.md's fields

Some sections of [Writing a ticket](#writing-a-ticket) live in Backlog.md's own fields instead of the description, so the board can show progress:

| Section | Backlog.md field | Written with |
|---|---|---|
| **Phases** | Implementation Plan | `--plan` and `--append-plan`. A phase is marked done in place, with what it changed. |
| **Tests** | Acceptance Criteria | `--ac`, one case per criterion, prefixed with its suite. Checked with `--check-ac` only on objective evidence, such as a passing test. |
| **Docs** | Definition of Done | `--dod`, one item per doc, ADR, or `AGENTS.md` line. Checked with `--check-dod` once updated. |
| **Blocked by** | Dependencies | `--dep` |
| The latest handoff | Implementation Notes | `--notes` ([Handoffs](#handoffs-in-backlogmd)). Never `--append-notes`: the notes hold only the latest handoff. |
| — | Final Summary | `--final-summary`, when the ticket moves to its final status: what landed and where, how it was verified, and any follow-up tickets. |

Everything else stays in the description: *Context*, *Scope*, *Design*, *Out of scope*, *Working across sessions*, *Changes*, and the **Related:** and **ADR:** lines. Changing the plan, the acceptance criteria, or the Definition of Done is a scope change, and gets a dated *Changes* line like any other ([Changing a ticket](#changing-a-ticket)). A decision made during the work goes in the description, with a *Changes* line, or in an ADR, not in the notes.

A ticket moves to its final status only when every acceptance criterion and Definition of Done item is checked, and the final summary is written.

### Handoffs in Backlog.md

Comments can be added but not deleted, so the latest handoff lives in the ticket's **Implementation Notes**: `backlog task edit TASK-N --notes "<handoff>"`, which replaces the previous handoff. The handoff format is still the ticket's first comment (`--comment`), posted when the ticket becomes multi-session. A mistake is fixed by writing the corrected handoff with `--notes`, not by a correction comment.

## Without a tracker

If the developer opted out (DD-03 decision 4):

- no `TODO` is written in code or docs. Raise the gap with the developer instead;
- open decisions have `—` as owner;
- ticket text, if the developer wants it for their own notes, is given in the conversation in the format above.
