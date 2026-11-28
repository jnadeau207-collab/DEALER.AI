# ADR-0004: Domain Commands as Mutation Boundary

**Status:** Accepted planning baseline.

**Context:** UI, API clients, integrations, jobs, and AI agents must not implement separate business rules.

**Decision:** All mutations pass through typed domain commands with authentication, authorization, validation, idempotency, approval, audit, and event publication.

**Consequences:** Command contracts require care. No raw SQL or unrestricted generic mutation tool for agents or external integrations.
