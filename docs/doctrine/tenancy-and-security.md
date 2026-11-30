# D-SEC — Tenancy, Data Protection & Audit

Status: **normative**.

## 1. Tenant model

- **Tenant** = the customer organization (a dealer group). Contains 1..N
  **entities** (legal entities / EINs) which contain 1..N **stores**
  (rooftops). Users belong to a tenant, with store-scoped permissions.
- Every tenant-owned row has `tenant_id UUID NOT NULL`. No exceptions;
  platform-global reference data (vendor price books, tax tables, VIN
  decode caches) lives in a separate schema with no tenant data.
- **Price books:** vendor-published catalogs are global reference data;
  any tenant-specific cost/price overrides are tenant rows.

## 2. Enforcement layers (defense in depth)

1. **Postgres RLS** on every tenant table: `USING (tenant_id =
   current_setting('app.tenant_id')::uuid)` with `FORCE ROW LEVEL
   SECURITY`; the application connects as a non-owner role with no
   BYPASSRLS. The shell sets `app.tenant_id` per transaction
   (`SET LOCAL`) from the authenticated principal — never from request
   input.
2. **Kernel** `same_tenant(ctx)` in every command evaluation.
3. **Application** guards in repositories (belt and braces; tests prove
   RLS alone blocks cross-tenant access).
4. **Jobs/queues:** every job payload carries tenant_id; workers set the
   GUC before touching the DB; jobs without tenant context fail closed.
5. **Search/analytics/files:** per-tenant index namespaces or mandatory
   tenant filters enforced by a wrapper; object storage paths prefixed by
   tenant and access via short-lived signed URLs; analytics warehouse
   uses row access policies.
6. **Logs:** structured logs carry tenant_id; PII is never logged
   (redaction at logger level); log access restricted.
7. **Agents:** agent credentials are tenant-bound tokens; tool layer
   cannot override tenant.

Automated tests: a cross-tenant leak suite runs every command and read
model with a mismatched tenant and asserts zero rows / denial.

## 3. Immutability

- Append-only tables: `journal_entries`, `journal_lines`,
  `inventory_movements`, `unit_cost_layers`, `consent_events`,
  `audit_log`, `domain_events`. DB triggers reject UPDATE and DELETE;
  the app role has only SELECT/INSERT grants on them. TRUNCATE revoked.
- Balanced-entry enforcement in DB (deferred constraint trigger) in
  addition to the kernel — two independent checks.
- Audit log is hash-chained per tenant (`hash = H(prev_hash ‖ row)`),
  periodically anchored (daily digest stored separately).

## 4. Sensitive data classes

| Class | Examples | Handling |
|---|---|---|
| S3 — regulated identifiers | SSN/TIN, DL #, DOB, bank account, credit app, income | Field-level encryption (per-tenant DEK, KMS-wrapped), masked by default, reveal = command with purpose, every read logged |
| S2 — customer PII | name, address, phone, email | Encrypted at rest (volume/DB), access by role, export logged |
| S1 — business confidential | costs, margins, pay plans | Role/field permissions |
| S0 — reference | price books, tax tables | — |

PAN/CVV: never stored or logged (tokenized at terminal/processor).

Ledgers reference customers by surrogate id only, so PII can be
pseudonymized for privacy deletion requests without touching ledgers.

## 5. Authentication

MFA mandatory (WebAuthn/passkeys preferred, TOTP fallback). Shared-terminal
pattern: device session + PIN/badge user switching; step-up re-auth for S3
reveal, overrides, refunds, approvals. SSO (OIDC/SAML) for groups.

## 6. Incident response hooks

- "Access report" query: all S3/S2 reads by principal/time window.
- "Blast radius" query: all customers whose records were exported/
  revealed in a window → supports the ≥ 500-consumer FTC notification
  determination within the 30-day window.
