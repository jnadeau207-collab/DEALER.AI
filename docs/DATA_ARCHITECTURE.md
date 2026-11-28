# Dealer.AI Data Architecture and Canonical Model

## Design goals
A durable operational record for a multi-entity dealer group; strict tenant isolation; financial and inventory auditability; flexible vertical attributes without turning core facts into untyped JSON; rebuildable projections; complete export; migration lineage.

## Ownership boundaries
Each bounded context owns its write model, invariants, command handlers, and events. Cross-context references use stable IDs and published contracts. Do not allow modules to update another context's tables directly. Shared reference data (tenant, legal entity, location, employee identity) has explicit ownership and versioning.

## Core identity strategy
- Every entity has immutable internal UUID, tenant ID, created/updated metadata, and optimistic version.
- External identifiers are namespaced by provider, tenant, entity, object type, and source key; uniqueness constraints prevent duplicate imports.
- Human-readable numbers (RO number, invoice, PO, deal) are separately sequenced per configured scope; never use them as database primary keys.
- Serial/VIN/HIN identifiers have normalized comparison form plus original display form; enforce uniqueness only within the legally/operationally correct scope and handle reused/invalid identifiers as reviewed exceptions.
- Merges preserve aliases, source IDs, and a durable redirect/lineage record; never delete the losing identity silently.

## Tenant and entity dimensions
Tenant is the security boundary. Legal entity is the accounting/tax boundary. Location is operational; department is responsibility/profit center; warehouse/bin is stock location. These dimensions must not be conflated. Consolidated reporting aggregates legal entities without merging ownership, tax, or ledgers. Intercompany transfer requires paired records and due-to/due-from reconciliation.

## Facts, projections, and ledgers
**Immutable facts:** posted journals, inventory movements, payment settlement events, signatures, approvals, audit events, external provider receipts, and posted document versions. Corrections append compensating facts.
**Mutable aggregates:** drafts, work queues, configuration drafts, estimates before approval, and integration connection state; use optimistic versioning and explicit transitions.
**Projections:** inventory balances, customer timeline, dashboard totals, search documents, availability, and aging. Projections are rebuildable, versioned, and carry as-of/watermark. They cannot authorize a transaction unless source-of-truth checks are performed in the write transaction.

## Money and quantity types
Never use binary floating point for currency. Use decimal minor-unit representation with currency code, precision, rounding mode, and tax treatment. Preserve source amount and rounded posted amount. Define deterministic allocation of residual cents across invoice lines. Quantities use unit-of-measure and configured precision; conversions are versioned. Costing policy (FIFO, average, specific identification, etc.) is selected per inventory class and must be approved by accounting; serial units generally require specific cost stack.

## Transaction boundaries
A command validates tenant, policy, aggregate version, state transition, and invariants. It writes aggregate facts, ledger/movement facts, audit, and outbox in one database transaction where atomicity is required. External calls happen outside DB transaction using durable outbox/job state; provider response is persisted before next state transition. Never hold database locks while waiting on remote provider.

## Concurrency
Use optimistic concurrency for ordinary aggregate edits. For stock reservation, allocation, serial availability, numbering, payment application, and period close, use database constraints/locking/serializable transaction where appropriate. Handle serialization failures with bounded retry and same idempotency key. PostgreSQL documents that serializable transactions can abort when concurrent patterns cannot be represented as a serial execution; callers must retry safely. Row-level security is defense in depth, not the sole tenant boundary: command services still validate identity, entity scope, and authorization.

## Event and projection design
Transactional outbox row is committed with source facts. Dispatcher publishes at-least-once; consumers dedupe by event ID and apply aggregate version checks. Maintain consumer offsets/watermarks and dead-letter queue. Rebuild projection from event/source history; compare projection checksums to authoritative ledgers. Events are versioned; schema evolution uses additive fields and explicit upcasters. No event payload includes secrets or unnecessary restricted PII.

## Data lifecycle
Every data class has owner, purpose, sensitivity, source, legal basis/consent where relevant, retention schedule, deletion/hold policy, export format, and processor/subprocessor list. Legal holds suspend eligible deletion. Deletion requests use a domain-specific process that preserves legally required transaction/audit records while minimizing personal data where permitted. Retention must be configurable by jurisdiction and record type, not a single tenant-wide TTL.

## Database controls
Foreign keys and unique constraints for core relationships; check constraints for nonnegative amounts/quantities where valid; exclusion/unique constraints for active reservations where applicable; append-only permissions for immutable ledgers; RLS policies as defense in depth; migration role separated from runtime role; no application superuser; encrypted backups; PITR; schema migration expand/contract. Test RLS using actual non-owner roles because table owners can bypass row security unless configured otherwise.

## Required reconciliation dimensions
Tenant, legal entity, location, department, currency, posting date, source aggregate, external provider, and cost layer. Every derived report includes query filters, as-of time, and lineage to source facts.
