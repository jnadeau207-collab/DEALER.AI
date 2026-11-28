# ADR-0002: PostgreSQL Transactional Source of Truth

**Status:** Accepted planning baseline.

**Context:** Financial and inventory facts require relational constraints, transactions, locking, and consistent query semantics.

**Decision:** PostgreSQL is the primary transactional database. Search and analytics are derived projections. Critical financial, tax, inventory, consent, and authorization fields remain typed and constrained.

**Consequences:** Schema migrations and tenant isolation require rigor. Projections can be rebuilt from authoritative records/events. Revisit only with concrete workload evidence.
