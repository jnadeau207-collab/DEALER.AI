# Dealer.AI API and Event Contracts

## Principles
REST/JSON initially; OpenAPI is source contract. Version public routes/schemas. Use typed commands, queries, and events. OAuth2/service credentials with tenant-scoped permissions. Cursor pagination, stable external IDs, filtering, rate limits, request IDs, consistent errors, audit. Every mutation and provider callback is idempotent. Webhooks are signed and replayable. No direct database access for partners or agents.

## Command envelope
command ID; tenant/entity/location; actor (user/service/agent); aggregate type/ID; expected version; idempotency key; schema version; source/reason; correlation ID; requested timestamp; typed payload. Server derives authorization context. Client claims are not trusted without authenticated binding.

## Response envelope
Success returns operation ID, aggregate ID/version, resulting state, event IDs, and pending work. Rejection returns stable error code, field/domain details, retryability, and remediation. Never claim completion before durable acceptance and verification.

## Query contract
Explicit tenant scope, row/field permission enforcement, freshness/as-of metadata, cursor pagination, and provenance for derived metrics. Search cannot reveal inaccessible record existence.

## Event envelope
Event ID/type/schema version, tenant/entity/location, aggregate ID/version, occurred/recorded timestamps, source, correlation/causation IDs, payload. Consumers idempotent. Delivery attempts and dead letters visible.

## Illustrative commands
customers.create; customers.merge.preview/commit; leads.create; opportunities.advance; tasks.schedule; catalog.price_file.stage/validate/approve; inventory.reserve/release/transfer/count/adjust; purchasing.po.create/approve; purchasing.receipt.post; vendor_invoice.match; units.receive/inspect/transfer/deliver; sales.quote.create/order.accept/invoice.post/refund.request; deals.appraisal.create/funding.submit/delivery.approve; service.ro.open/estimate.submit/authorization.record/job.dispatch/labor.record/ro.complete; warranty.claim.submit/settlement.record; rental.reserve/checkout/return/settle; commerce.order.ingest; fulfillment.pick.verify/ship.confirm; accounting.journal.preview/post/reconciliation.resolve/period.close; workforce.time.approve; payroll.run.submit/reconcile; communications.message.send; agents.action.approve/reject; agents.run.cancel.

Names are examples pending schema design. High-risk commands require approval and reason.

## Webhooks
Subscription defines event allowlist, tenant scope, destination, secret version, enabled state. Sign body with timestamp/secret; validate signature and replay window. Retry with exponential backoff/jitter; preserve event ID; receiver deduplicates. Delivery history, redacted payload, response, replay, disable, and dead-letter tools. Replay is a new attempt for same event, not a new business event.

## Quality gates
OpenAPI lint; breaking-change detection; server/SDK contract tests; tenant/permission tests; idempotency/replay tests; sandbox; onboarding docs; deprecation policy and migration guide.
