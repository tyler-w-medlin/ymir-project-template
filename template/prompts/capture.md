# Capture

Turn what has been settled in this conversation into ADRs, docs, and index rows.

## 1. List what was settled

Read back through the conversation since the last capture. List each point that was **settled**, meaning the developer agreed to it or didn't push back on a recommendation they acted on. Then list separately each point that was **raised but not settled**.

Don't capture exploration. A recommendation the developer hasn't responded to is not settled.

## 2. Plan the changes

For each settled point, decide where it goes:

| It is… | It goes in |
|---|---|
| A new decision with real alternatives | A new ADR (`prompts/adr.md`) |
| A refinement of a decision in an ADR that is not yet built on | A new numbered decision in that ADR, or a new ADR that cites it. Never rewrite a `Decided` ADR's existing decisions. |
| A reversal of a `Decided` ADR | A new ADR that supersedes it, with the old one marked `Superseded by DD-NN` |
| A change to the project's purpose | `docs/vision.md`, if the developer confirms |
| A new term | `docs/glossary.md` |

For each unsettled point: an Open row (`prompts/open-question.md`), or nothing if it was idle speculation.

Then, for each ADR, plan the outcome's home in `docs/`, as a *Planned* section (DD-01 decision 1). A decision isn't **Documented** until that section exists.

## 3. Show the plan

Show the developer one table with: point, destination (new or existing file, and section), and a one-line summary. Wait for agreement or edits.

## 4. Write

- ADRs first, then their `decisions/README.md` rows, then the `docs/` sections, then the glossary.
- Follow `docs/writing-guide.md`. Docs cite ADRs and never restate their reasoning.
- If a section of `AGENTS.md` is no longer true (Tech Stack, Repo Structure, Required Reading, Where the Rules Live), update it.
- If there's a tracker, offer tickets for any work the decisions create, and for each new Open row.

## 5. Report

List the files changed and the open questions recorded, and suggest the most useful next topic to discuss.
