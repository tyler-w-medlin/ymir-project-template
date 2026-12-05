# Record an open question

Record a design question that needs a decision but isn't ready for one.

1. **Phrase the question** so its answer is a decision: "Where does TLS terminate: the load balancer or the gateway?", not "TLS".
2. **Check** that `decisions/README.md` doesn't already have it, Open or Decided. If it's part of an existing Open row, widen that row instead.
3. **Number it** with the next unused DD number. The number is reserved from now on.
4. **Owner:**
   - With a tracker: offer to create a decision ticket (`prompts/ticket.md`), labelled `decision` where the tracker has labels. That ticket is the owner. Its sections:
     - *Context:* the constraints gathered so far, and the vision goals and ADRs the answer must satisfy.
     - *Scope:* the questions the ADR must answer. Any spike stays outside the main source tree ([Development § Phases](../docs/development.md#phases)).
     - *Tests:* "DD-NN is written from `decisions/_template.md` with Status Decided", and "Every rejected option in DD-NN says why it lost". Add any spike result the ADR must record.
     - *Docs:* "The DD-NN row is in the Decided table of `decisions/README.md` with Documented: Yes", plus the docs section the outcome lands in, as a *Planned* section if unbuilt.
     - *ADR:* DD-NN.
   - Without one: the owner is `—`, and constraints aren't recorded anywhere else (DD-01 decision 4).
5. **Add the row** to the Open table. Don't create an ADR file.
6. If a docs section depends on the answer, mark the gap there as `TODO(XXX-N)` naming the owner ticket. With no tracker, leave it unmarked and tell the developer.
