# Writing Guide

How everything in this repo is written: docs, ADRs, doc comments, agent guides, and tickets. Where content goes is DD-01. This page is how it reads.

## Voice

- **Plain and short.** One idea per sentence. Prefer the common word.
- **State facts.** Write "The device rebuilds its reminders after every import", not "The device should" or "We will".
- **Present tense, as designed or built.** Docs describe the system as it is meant to be or as it is. Never what it used to be, what changed, or which ticket changed it.
- **No plan vocabulary** in docs or code: no phases, sprints, or "for now". Future work is a `TODO(XXX-N)`.
- **Name things exactly.** Code identifiers, files, commands, and values go in backticks. Use the [glossary's](glossary.md) terms, and don't swap in synonyms.
- **Lead with the rule, then the detail.** A reader who stops after the first sentence of a section should still know the rule.

## Citations

- An ADR is cited as `DD-NN`, or `DD-NN decision N` for one decision.
- A docs rule is linked by its section: `[Page § Section](page.md#section)`.
- A ticket is named by its slug, `XXX-N`, and never quoted in code except in a `TODO(XXX-N)`.
- Cite. Don't restate (DD-01 decision 1).

## Structure

- **Headings are anchors.** One rule per section, with a heading that names it. Renaming a linked heading means updating its links.
- **Tables for enumerations** (options, fields, statuses, mappings). **Lists for steps and rules.** Prose for reasoning.
- **Diagrams** are ASCII in fenced blocks, so they diff and render everywhere.
- ***Planned*** is a blockquote under the page title, or under a section heading when a page is partly built.

## ADRs

- The title states the decision, not the question: "Sync through CloudKit sharing", not "Which sync approach?".
- Each decision is a numbered `###` heading stated as fact, so it can be cited.
- *Options considered* gives each rejected option a heading ending in "— rejected", with the reason it lost. When there are many, use a table with a "Why not" column.
- *Consequences* lists what changes and what risks are accepted.
- Write it once. After `Decided`, only error corrections and a supersession mark.

## Doc comments

- Answer "what must I know to change this file safely?" (DD-01 decision 2).
- Every invariant keeps a one-sentence reason.
- Cite system-wide rules. Don't restate them.
- No history, no plans. `TODO(XXX-N)` for future work.

## `AGENTS.md`

- Imperative, one or two lines per rule, each ending in a link to its home.
- *Required Reading* maps an area of the repo to the pages to read before touching it.
- *Where the Rules Live* lists the rules most likely to be broken, as pointers only.
- Anything only an agent needs, and that has no other home (tool quirks, for example), lives in a short section of its own and says it is documented only there.

## A sub-project's `AGENTS.md`

When the repo grows a sub-project (an app, a service, infrastructure), it gets its own `AGENTS.md`, with a `CLAUDE.md` symlink beside it (DD-01 decision 7). It has these sections, in this order, leaving out any that are empty:

1. **Title and one-line summary**
2. **Repo Structure:** an annotated tree of the sub-project
3. **Tech Stack**
4. **Commands:** its tasks, as a table
5. **Required Reading:** area → page, with paths from the repo root
6. **Where the Rules Live:** rule → home
7. **Enforcement:** what `task lint` encodes, as a list, and how each rule is tested

The root `AGENTS.md` lists each sub-project's guide in *Required Reading*.

## Tickets

Ticket format is [Work Tracking § Writing a ticket](work-tracking.md#writing-a-ticket). The voice above applies to tickets too.
