# Write a ticket

Write a ticket in the house format.

1. **Search first.** Search the tracker for related tickets, with a small limit. Never list a whole project. If one already covers this, offer to update it instead.
2. **Draft** following `docs/work-tracking.md` § *Writing a ticket*:
   - Title as `Area: what it delivers`.
   - *Context* says why, and names the tickets and ADRs it builds on.
   - *Scope* says what, including what is **Not changed**.
   - *Tests* and *Docs* are concrete: suites and cases, files and sections.
   - For multi-session work, add *Phases* and the *Working across sessions* block, and plan a first comment holding the handoff format.
   - Footer lines: **Blocked by**, **Related**, **ADR**, as they apply.
   - In Backlog.md, *Phases*, *Tests*, *Docs*, and **Blocked by** go in its own fields, and are passed as flags ([Work Tracking § Backlog.md](../docs/work-tracking.md#backlogmd)).
3. **Size check.** If the scope has parts that could ship separately, propose splitting it, and link the parts with relations.
4. **Show** the developer the full text and the project and priority it will go in. Create it only once they agree.
5. **Link** it to related tickets with relations, and, for a multi-session ticket, post the handoff format as its first comment.
6. If the tracker can't be reached from this session, give the developer the text to post themselves. For a CLI tracker, give one ready-to-run command per ticket.
