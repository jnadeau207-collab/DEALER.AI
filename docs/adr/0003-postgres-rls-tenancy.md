# ADR-0003 — Shared-schema multi-tenancy with forced Postgres RLS

Status: Accepted

## Decision
Single database, shared schema, `tenant_id` on every tenant row, `FORCE
ROW LEVEL SECURITY`, app connects as a non-owner role, tenant set by
`SET LOCAL app.tenant_id` per transaction from the authenticated session.
Unset tenant ⇒ zero rows (fail closed). Large tenants may later move to
dedicated databases with the same schema.

## Consequences
+ Operationally simple; strong isolation enforced below the app.
− Every query path must run inside a tenant transaction; background jobs
  must set the GUC (enforced by worker wrapper + tests).
