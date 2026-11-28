# ADR-0001: Modular Monolith First

**Status:** Accepted planning baseline.

**Context:** Dealer workflows cross accounting, inventory, sales, service, and fulfillment. Strong transaction consistency and an initial small team favor one deployment with explicit domain boundaries.

**Decision:** Start with a modular monolith. Each bounded context owns domain model, commands, queries, and invariants. Cross-context operations use explicit workflows. Split services only when measured needs justify it.

**Consequences:** Simpler local transactions and deployment; disciplined boundaries are mandatory. Avoid shared-table shortcuts and hidden cross-context writes. Revisit with scale, fault isolation, or team ownership evidence.
