# A-01 — System Architecture Overview

Status: architecture baseline. Decisions recorded in `docs/adr/`.

## 1. Shape

```
 ┌───────────────────────────────── Clients ─────────────────────────────────┐
 │ Web app (counter, office)   Tech PWA (offline)   Lot/yard PWA   Agents   │
 │        │                         │                    │           │      │
 │   Hardware bridge (local: printers, drawers, scanners, EPC transfer)     │
 └────────┼─────────────────────────┼────────────────────┼───────────┼──────┘
          ▼                         ▼                    ▼           ▼
 ┌──────────────────────────── Application Shell (/app, TypeScript) ─────────┐
 │ API gateway: authN (MFA/WebAuthn), tenant resolution, rate limits         │
 │ Command bus ──► handler ──► Kernel call (/core) ──► Tx: write aggregate,  │
 │                                │                     subledger, journal,  │
 │                                │                     domain_events, outbox│
 │ Query side: projections / read models / search (tenant-scoped)            │
 │ Agent runtime: observation API, tool layer (= commands), proposal queue   │
 │ Integration workers: inbound webhooks, outbox dispatch, connectors        │
 │ Document service: PDF render (versioned templates), e-sign                 │
 └─────────────────────────────┼─────────────────────────────────────────────┘
                               ▼
 ┌──────────── PostgreSQL (RLS, append-only ledgers, outbox) ───────────────┐
 │ Object storage (photos, PDFs; tenant-prefixed, encrypted)                 │
 │ KMS (per-tenant DEKs)   Queue (from outbox)   Search index (per tenant)   │
 └───────────────────────────────────────────────────────────────────────────┘

 ┌──────────── Verified Kernel (/core, Bend 2) ─────────────────────────────┐
 │ Pure functions: posting validation, costing math, FSM guards,             │
 │ can_execute, tax/price arithmetic (later). Compiled to a library the       │
 │ shell links/invokes. No I/O.                                               │
 └───────────────────────────────────────────────────────────────────────────┘
```

## 2. Command lifecycle (write path)

1. Receive envelope (D-CMD). Authenticate; bind `tenant_id` from session.
2. Idempotency lookup `(tenant_id, command_type, idempotency_key)` → if
   found, return stored result.
3. Load aggregate(s) at `expected_version` (row lock / version check).
4. Build kernel input: `CommandContext`, current state, proposed
   transition, derived journal entry.
5. **Kernel evaluate:** `can_execute`, FSM guard, `is_balanced` + strong
   journal checks, costing. Reject → typed error, nothing written.
6. Single DB transaction: aggregate update (mutable *document* tables
   only, versioned), append subledger movements, append journal
   entry+lines, append domain event(s), append outbox message(s), store
   idempotency result. DB triggers re-check immutability & balance.
7. Commit. Outbox dispatcher publishes events to queue → projections,
   agents, integrations.

Kernel and DB both enforce balance and immutability: two independent
implementations of the same law (defense in depth, cross-checked in tests).

## 3. Read path

Projections (read models) built from domain events + direct tables for
latency-critical lookups (parts search). Agents read the same projections
through the observation API with role-based field filtering.

## 4. Kernel integration strategy

Bend 2 is young (2.x released 2026). Risk mitigation (ADR-0002):
- The kernel API is defined as a language-neutral contract
  (`core/CONTRACT.md`) with JSON-serializable inputs/outputs.
- A TypeScript **reference implementation** of each law is maintained in
  `/app/src/kernel-ref` and differential-tested against the Bend build
  (property-based tests over generated inputs) — the Bend proofs give
  correctness, the differential tests prove the binding.
- If the Bend toolchain blocks delivery, the shell can run on the
  reference implementation behind the same interface; proofs continue in
  parallel. This never relaxes a law.

## 5. Tech stack (baseline)

| Concern | Choice |
|---|---|
| Kernel | Bend 2 (proofs + compiled pure functions) |
| Shell language | TypeScript (Node 22 LTS) |
| API | HTTP/JSON (OpenAPI 3.1), WebSocket for live updates; STAR-aligned external adapter |
| DB | PostgreSQL 16+ (RLS, append-only triggers, logical replication for projections/analytics) |
| Queue | Outbox → durable queue (start with Postgres-backed queue; graduate if needed) |
| Search | Postgres trigram/FTS first; dedicated engine when price-book scale demands |
| Web UI | React + TypeScript, local-first store, keyboard-first component kit |
| Mobile | PWA (offline: IndexedDB command queue); native shell later if needed for hardware |
| Hardware bridge | Small signed native service (Rust or Go) on localhost WebSocket |
| Docs/PDF | HTML templates → headless Chromium PDF; hashed and stored immutably |
| Infra | Containerized; managed Postgres; KMS; IaC; US region (CA region later) |
| Observability | OpenTelemetry traces/metrics/logs with tenant tags, PII redaction |

## 6. Non-functional targets

- Counter interactions per R-09 budgets.
- RPO ≤ 5 min, RTO ≤ 1 h (Tranche 3); PITR on Postgres.
- 99.9% monthly availability for core write path at GA.
- Every tenant exportable in full in documented formats within 24 h.
