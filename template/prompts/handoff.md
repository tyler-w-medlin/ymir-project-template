# Post a handoff

End a session on a multi-session ticket so the next session can pick up cold.

1. **Gather:**
   - the branch and last commit, or "uncommitted", from git;
   - what changed this session, by file, from the working tree's changes;
   - what's half-done and where it stops;
   - the first concrete next step;
   - anything agreed beyond the description, with its reason;
   - open questions for the developer;
   - the last `task lint` and `task test` results, as the developer reported them. Write "not run" if you don't know.
2. **Update the description first** if anything agreed changes the scope or design. Add a dated *Changes* line, shown to the developer before you edit (`docs/work-tracking.md` § *Changing a ticket*).
3. **Draft** the handoff in the ticket's handoff format (its first comment, or `docs/work-tracking.md` § *Handoffs*). Mark finished phases done in the description's *Phases*.
4. **Show** the developer the handoff, then post it.
5. **Delete the previous handoff**, with the developer's go-ahead. Keep the format comment.
