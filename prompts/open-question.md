# Record an open question

Record a design question that needs a decision but isn't ready for one.

1. **Phrase the question** so its answer is a decision: "Where does TLS terminate: the load balancer or the gateway?", not "TLS".
2. **Check** that `decisions/README.md` doesn't already have it, Open or Decided. If it's part of an existing Open row, widen that row instead.
3. **Number it** with the next unused DD number. The number is reserved from now on.
4. **Owner:**
   - With a tracker: offer to create a ticket in the format of `docs/work-tracking.md` § *Writing a ticket*, whose Context holds the constraints gathered so far. That ticket is the owner.
   - Without one: the owner is `—`, and constraints aren't recorded anywhere else (DD-01 decision 4).
5. **Add the row** to the Open table. Don't create an ADR file.
6. If a docs section depends on the answer, mark the gap there as `TODO(XXX-N)` naming the owner ticket. With no tracker, leave it unmarked and tell the developer.
