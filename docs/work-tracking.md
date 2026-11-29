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

**In a tracker without comments**, such as Backlog.md, the handoff format and the latest handoff are the last two sections of the ticket body, under `## Handoff format` and `## Handoff`. Each new handoff replaces the old one.

## Without a tracker

If the developer opted out (DD-03 decision 4):

- no `TODO` is written in code or docs. Raise the gap with the developer instead;
- open decisions have `—` as owner;
- ticket text, if the developer wants it for their own notes, is given in the conversation in the format above.
