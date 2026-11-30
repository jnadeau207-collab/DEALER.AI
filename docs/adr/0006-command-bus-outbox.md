# ADR-0006 — Command bus with transactional outbox

Status: Accepted

## Decision
All writes go through typed commands (envelope in D-CMD). A command's
aggregate changes, ledger rows, domain events and outbox messages commit
in one transaction. External side effects (APIs, SMS, webhooks) are
dispatched from the outbox after commit, idempotently.

## Consequences
+ No lost or phantom side effects; replayable integrations.
− Eventual consistency for projections/integrations (seconds).
