# Dealer.AI Integration Blueprint

## Integration principles
Integrations are untrusted distributed systems. They are not database extensions. Provider state can be late, duplicated, incomplete, reordered, rate-limited, or unavailable. Dealer.AI remains the authority for its own business records and reconciles external state explicitly.

## Adapter contract
Each adapter declares: provider/version; supported objects/events; tenant scopes; authentication type and secret rotation; required permissions; data classification; rate limits; idempotency behavior; pagination/cursors; webhook signature algorithm; retryability map; external ID mapping; reconciliation method; sandbox/production differences; support owner; contract renewal/termination; and data deletion/export obligations.

## Connection lifecycle
Unconfigured → credentials pending → validation → active → degraded → reauthentication required → disabled. Credentials are stored in a secret manager and never returned to clients after write. Tenant admin grants connection scope. Revocation disables jobs and webhook subscriptions, preserves history, and provides safe credential deletion.

## Inbound data
1. Verify provider signature/authentication.
2. Enforce timestamp/replay window and provider event ID uniqueness.
3. Persist raw envelope in restricted quarantine with retention limit.
4. Normalize schema and validate tenant mapping.
5. Resolve external identifiers; do not fuzzy-match into financial transactions without review.
6. Apply idempotent domain command.
7. Store provider acknowledgement/correlation and resulting Dealer.AI IDs.
8. Route conflicts to visible reconciliation queue.

## Outbound commands
Persist intent/outbox first; dispatch with stable idempotency key; record attempt, provider response, latency, and next retry. Distinguish accepted, completed, rejected, unknown outcome, and timeout. Unknown outcome triggers lookup/reconciliation before resending where provider semantics require it. Do not retry non-idempotent financial commands blindly.

## Webhooks
HMAC/signature validation over raw body; constant-time comparison; timestamp and nonce/event dedupe; key rotation; allowlisted endpoints; TLS; bounded payload; rate limiting; no open redirect/SSRF; redact secrets. Persist delivery attempt with status and response. Replay uses original event identity and must be safe.

## Priority integration families
- Parts suppliers/manufacturers: catalog, supersession, price files, availability, purchase orders, acknowledgement, shipment, invoice, credits.
- OEM/vehicle data: fitment, VIN decoding, recall/campaign, warranty eligibility, registration/title data where authorized.
- Payment providers: hosted fields/terminal, authorization, capture, void, refund, token lifecycle, batch settlement, chargebacks, fees.
- Banks: statement imports, ACH/check files or bank APIs, account verification where supported; no assumption that all banks support reliable real-time APIs.
- Tax: jurisdiction determination, rate calculation, exemption certificate, filing exports, refund/credit behavior, effective dates.
- Lenders/F&I: consented application transfer, stipulation status, decision, contract, funding, reserve, chargeback; strict data minimization and provider authorization.
- E-sign/document: document hash, signer identity/evidence, delivery, view, consent, signature, completion certificate, revocation/cancellation.
- Communications: email/SMS/voice, delivery receipts, opt-outs, suppression lists, phone-number registration and sender requirements as applicable.
- Payroll: employee/time export, provider calculation/acceptance, pay register, tax liabilities, reconciliation.
- Commerce/carriers: order, inventory, tracking, rates, labels, shipment events, RMA, settlement.
- Analytics/accounting export: controlled mappings, file checksum, acceptance/rejection, duplicate prevention, reconciliation.

## Partner certification
Sandbox test suite for authentication, tenant isolation, schema, pagination, rate limits, duplicate events, retries, timeouts, signature validation, malformed payload, provider outage, reconciliation, data deletion, and credential revocation. Certification records adapter version and provider environment. Production credentials require tenant approval and security review.
