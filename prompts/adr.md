# Write an ADR

Write one Architecture Decision Record.

1. **Number it.** Use the next DD number not used by any Decided or Open row in `decisions/README.md`. If it answers an Open row, take that row's number, and move the row to Decided.
2. **Copy** `decisions/_template.md` to `decisions/DD-NN-short-slug.md`.
3. **Gather.** Get the context, the decisions, and the alternatives from the conversation and from the owning ticket, if there is one. Ask the developer about anything missing. In particular, ask why each rejected option lost, if that isn't clear. Don't invent reasons.
4. **Write it** following `docs/writing-guide.md` § *ADRs*:
   - The title states the decision.
   - Each decision is a numbered heading, stated as fact.
   - Every real alternative appears under *Options considered* with why it lost.
   - *Consequences* covers code, data, docs, operations, users, and the risks accepted.
   - Set Weight using the legend in `decisions/README.md`, and fill in Related.
5. **Index it.** Add or update its row in `decisions/README.md`, with a one-sentence outcome and `Documented: No`.
6. **Document it.** Write the outcome's home in `docs/` (a *Planned* section if unbuilt), then set `Documented: Yes`. If that is deliberately left for later, say so to the developer, and leave it `No`.
7. **Show** the developer the ADR and the index row before finishing.
