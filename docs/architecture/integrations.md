# A-03 — Integration Architecture

Status: architecture baseline. Implements AGENTS rule 6.

## Connector contract

Each connector is a versioned package `integrations/<kind>/<name>@vN`:

| Part | Requirement |
|---|---|
| Manifest | id, version, direction (in/out/both), entities touched, risk tier of each write |
| Config schema | JSON Schema; secrets referenced by id (secret manager), never inline |
| Mapping | Declarative (YAML/DSL) where possible; code only for exceptions; fixtures with synthetic data |
| Idempotency | Inbound: dedupe on (connector, external_event_id). Outbound: idempotency key per outbox message |
| Delivery | Outbox → dispatcher; exponential backoff; dead-letter with reason |
| Replay | Any inbound payload (stored raw, encrypted, retention-limited) can be re-processed; any outbound message re-sent idempotently |
| Reconciliation | Periodic job comparing our state vs. counterparty (e.g. floored units vs. lender list, webstore stock vs. ours); exceptions surfaced |
| Health | last success, lag, error rate, unreconciled count — visible to tenant admins |

## Inbound

Webhooks terminate at `/hooks/<connector>/<tenant-slug>`: verify signature,
persist raw → enqueue → process via the same command bus (actor =
integration principal, its own role and tier limits). Polling connectors
(SFTP price files, statements) run as scheduled jobs producing the same
commands.

## Outbound

Commands append outbox rows in the same transaction; the dispatcher calls
external APIs. External side effects never happen inside the DB
transaction.

## Price-file pipeline

`fetch → stage (raw) → parse (vendor mapping) → validate (schema,
cycles, deltas > threshold) → diff report → activate (atomic swap of
price-book version) → notify`. Global data; tenant-specific overrides
untouched.

## External API (ours)

- Public REST (OpenAPI 3.1) with OAuth2 client credentials per tenant
  app; scopes per resource; webhooks for domain events (signed).
- External shapes align to the STAR retail domain model where an
  equivalent exists (adapter layer); specialty extensions under our
  namespace.
