# Dealer.AI Test Strategy and Release Gates

## Philosophy
Test business invariants and complete workflows, not just screens. Every critical requirement needs positive, negative, concurrency, retry, permission, migration, and observability coverage.

## Test layers
Unit tests for money/tax/pricing/cost/state/policy; property-based tests for journal balance, allocation, rounding, quantities, and idempotency; real PostgreSQL integration tests for constraints/transactions/locks/tenant isolation; API/webhook/SDK/provider contract tests; end-to-end workflow tests; security tests for tenant escape/IDOR/escalation/audit/injection/files/secrets/exports; resilience tests for restarts, duplicate webhooks, outages, timeouts, rate limits, dead letters, replay; load tests for counter search, availability, price imports, receiving, close, reporting; accessibility/usability; disaster recovery and projection rebuild.

## Critical properties
- Journal lines sum to zero per ledger/currency.
- Inventory balance equals posted movements and approved opening positions.
- Reservations/allocations never exceed eligible availability.
- Payment applications never exceed unapplied funds.
- Refunds never exceed eligible settled amount.
- Same idempotency key yields one business effect.
- Event replay never duplicates accounting, stock, messages, or fulfillment.
- Unauthorized principals cannot read, mutate, export, or infer protected tenant data.
- Approval cannot be bypassed by API, mobile, integration, or agent.
- Locked periods and posted facts cannot be silently modified.
- Customer approval references exact estimate version/scope.
- Reports drill through to source facts.

## Release gates
No critical/high security finding; cross-tenant tests pass; ledger and subledgers reconcile; inventory movement/reservation/valuation pass; provider retry/idempotency/replay pass; migration tolerances signed off; sensitive reads and consequential actions audited; restore/RPO/RTO pass; core workflows meet latency/task thresholds; agent red-team passes; rollback/support runbooks approved.
