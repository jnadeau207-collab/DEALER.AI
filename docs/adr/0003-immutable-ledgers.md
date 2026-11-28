# ADR-0003: Immutable Financial and Inventory Ledgers

**Status:** Accepted planning baseline.

**Context:** Silent edits to posted journals or stock quantities destroy auditability and reconciliation.

**Decision:** Posted accounting and inventory effects are immutable ledger records. Correct errors with compensating entries and linked reversal/adjustment workflows. Balances are projections.

**Consequences:** Correction workflows are explicit. Every posting/movement must be idempotent and source-linked.
