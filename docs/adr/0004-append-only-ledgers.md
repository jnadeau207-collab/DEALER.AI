# ADR-0004 — Append-only ledgers enforced in the database

Status: Accepted (AGENTS rule 2)

## Decision
Ledger tables (journal entries/lines, inventory movements, unit cost
layers, consent events, audit log, domain events) reject UPDATE/DELETE via
triggers, and the app role is granted only SELECT/INSERT. Journal balance
is enforced by a deferred constraint trigger at commit, independent of the
kernel check. Corrections are reversal entries.

## Consequences
+ Tampering requires DDL privileges; auditable.
− Privacy deletion handled by keeping PII out of ledgers (surrogate ids).
