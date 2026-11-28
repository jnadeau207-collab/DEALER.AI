# Dealer.AI Operations, Reliability, and Support Engineering

## Service objectives
Define service-level indicators and objectives with pilot dealers rather than inventing universal numbers. At minimum measure interactive API availability/latency, command success, queue age, webhook delivery, search freshness, report freshness, integration health, database saturation, backup age, and restore success. Separate user-visible availability from asynchronous provider completion.

## Reliability architecture
- Stateless application instances; durable PostgreSQL primary with point-in-time recovery and tested failover.
- Transactional outbox and durable queues; bounded retries with jitter; poison-message quarantine.
- Object storage with versioning, lifecycle and retention policy; malware scan before use.
- Search/analytics projections rebuildable from authoritative facts.
- Tenant-aware rate limits and fair scheduling so one large price import cannot starve counter sales.
- Circuit breakers and bulkheads around external providers; degraded-mode behavior documented per workflow.
- Idempotent commands and explicit unknown-outcome handling for external calls.

## Observability
Every request and business action has trace/correlation ID, tenant/entity/location, actor class, command/event ID, aggregate version, provider correlation, and redacted outcome. Structured logs exclude secrets and restricted payloads. Metrics cover business outcomes as well as CPU/DB: orders/hour, receipt lag, unallocated special orders, RO queue age, funding hold age, claims receivable aging, reconciliation breaks, failed messages, and inventory reservation conflicts. Audit records are distinct from diagnostic logs and have stronger integrity/retention controls.

## Backup and disaster recovery
Define RPO/RTO per service and contract. Encrypt backups; separate credentials/accounts; immutable/offline copy where feasible; verify checksums; test point-in-time restore and full tenant recovery; document key recovery. A backup is not accepted until restore is proven. Test recovery of database, documents, event queues, integration cursors, encryption keys, and audit history as a coherent set.

## Incident response
Severity matrix by confidentiality, integrity, availability, financial loss, operational downtime, and safety impact. Named incident commander, security lead, product/engineering lead, dealer contact, and counsel contact. Preserve evidence, isolate compromised credentials, disable affected integrations/agents, assess affected tenants/data, determine contractual/regulatory notification, restore known-good state, reconcile financial/inventory effects, and publish post-incident actions. Never let support directly edit ledger or stock balances to repair an incident.

## Support access
Support access is tenant-scoped, time-limited, reason-coded, approved for restricted data, visible to dealer admins, and logged. Use impersonation banners and separate support identity. Break-glass requires dual control, alerting, and post-event review. Support cannot silently disable audit or tenant policies.

## Operational readiness checklist
Runbooks; on-call ownership; provider contacts; maintenance windows; deployment/rollback; schema migration; queue replay; reconciliation; restore; credential rotation; security incident; customer communications; capacity plan; cost monitoring; tenant offboarding/export; data deletion/hold; status page; support escalation and training.
