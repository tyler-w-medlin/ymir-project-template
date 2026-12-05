# {{PROJECT_NAME}} — Design

What the system is, and how its parts fit together. **Why** it's this way lives in the ADRs in [`../decisions/`](../decisions/README.md) (DD-01).

Every design section is *Planned* until the code that builds it lands. That change removes the marker.

## Pages

| Page | Covers |
|---|---|
| [Vision](vision.md) | The problem, who it's for, goals, non-goals, success |
| [Glossary](glossary.md) | The project's terms, defined once |
| [Development](development.md) | The foundation gate, tests, linting, build orchestration, machine setup |
| [Work Tracking](work-tracking.md) | Tickets, handoffs, changing scope, `TODO`s |
| [Writing Guide](writing-guide.md) | How docs, ADRs, doc comments, and agent guides are written |

New design pages start from [`_template.md`](_template.md) and are added to this table.

## Where content goes

| Content | Home |
|---|---|
| A rule several parts of the system must agree on | One section of one page here, under a heading. The heading is the anchor other pages link to. |
| Rationale and rejected options | The ADR. Cite it as `DD-NN decision N`. |
| What one file must keep true | That file's doc comment |
| Plans and progress | The work tracker, never here |

**Headings are link targets.** Renaming a heading that other pages link to is a link change, so update its links in the same change.
