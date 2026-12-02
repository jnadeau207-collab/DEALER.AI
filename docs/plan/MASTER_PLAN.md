# MASTER PLAN — DEALER.AI

Status: **doctrine**. The sequenced plan from empty repo to drop-in
replacement for a specialty dealership. Each tranche has an exit gate;
per AGENTS rule 8, a tranche is done only when its workflows, reconciliation
checks and proofs pass — not when screens exist.

Doc map: research `docs/research/R-01..R-11` · doctrine `docs/doctrine/` ·
architecture `docs/architecture/` · decisions `docs/adr/` · kernel
`core/`.

## Phase D — Platform Definition (now; blocks Tranche 1+)

Per `READINESS_AUDIT.md`, the current docs are research-grade (~15–20% of a
buildable definition). No feature build starts until the **Definition Gate**
in `PLATFORM_DEFINITION_PROGRAM.md` passes. The build rules for agents are in
`AGENT_BUILD_PROTOCOL.md`; decisions are in `DECISIONS.md`; progress is in
`STATUS.md`.

## Tranche 0 — Foundations (built; provisional until Phase D completes)

Goal: the rails every feature runs on.

| # | Deliverable | Exit evidence |
|---|---|---|
| 0.1 | Governance: AGENTS.md, LAWS.bend v0, doctrine docs, ADRs | merged |
| 0.2 | Doctrine CI: forbidden-term check (hashed list), no UPDATE/DELETE on ledgers, command-catalog completeness | CI green |
| 0.3 | DB foundation migration: tenants/entities/stores, accounts, periods, journal entries/lines, inventory movements, domain events, outbox, audit log, idempotency; RLS; immutability & balance triggers | migration test suite green on real Postgres |
| 0.4 | Command envelope + bus skeleton (TS); kernel reference implementation of Laws 1–5 | unit + property tests |
| 0.5 | Bend 2 toolchain pinned; `bend check` in CI; K-01, K-03, K-10, K-11 proved | `bend check` zero holes in touched modules |
| 0.6 | Cross-tenant leak test harness | suite green |
| 0.7 | Synthetic data generator (customers, VINs with valid check digits, HINs, parts, vendors) | used by all tests; no real data |

## Tranche 1 — Ledger & Parts Counter (first sellable slice for parts-only stores / proof)

- COA seeding, periods, manual JE (non-control), reversals, trial balance.
- Parts: price book import (2 synthetic vendor formats + mapping DSL),
  supersession resolution, items, stock, pricing matrix, customer price
  levels, counter invoice with tender (cash/card via one processor),
  receipts, returns, special orders + deposits, POs, receiving, vendor
  bills (3-way match), cycle counts, WAC.
- Hardware: receipt printer, drawer, scanner wedge, label printer via bridge.
- Watchdog v0: subledger 1300 == GL; 2300 == open deposits; 2100 == open
  receipts.
- **Gate:** 10,000 synthetic counter transactions + 500 receipts +
  counts with subledger == GL to $0.00 continuously; counter speed-run
  < 7 s p95 human time in usability test.

## Tranche 2 — Customers, Consent & Service

- Party model, PII encryption, reveal logging, consent ledger, messaging
  (SMS/email) with consent gate, quiet hours.
- Service: appointments/capacity, ROs multi-job split-pay, 3C, labor ops,
  time clock, parts requests from RO, sublet, shop supplies, customer
  authorizations (remote approval + e-sign), RO invoicing (P-08), WIP.
- Warranty: claims, evidence, pre-audit, receivable, short-pay (P-09/P-10).
- Tech PWA offline v1. Voice-to-RO agent (Tier 1 draft) — first agent.
- **Gate:** end-to-end RO scenarios (customer/warranty/internal/split)
  reconcile; consent gate proven (kernel law + tests); agent proposals
  approved through the same bus.

## Tranche 3 — Units, Deals, F&I, Floorplan

- Unit FSM v1 (K-05..K-08), packages, cost layers, rigging/PDI
  capitalization (P-07), floorplan + curtailments + SOT tracking, trades
  (ACV/allowance/payoff), deal worksheets, taxes/fees engine (first 3
  states incl. ME/NH/MA-like rule shapes), F&I menu + products + reserve +
  chargebacks, CIT, document generation, e-sign, OFAC/Red Flags, Form 8300
  automation, credit integration (one aggregator), lender submission (one
  network).
- Syndication feed v1 (one marketplace + website feed).
- **Gate:** deal posting identity (P-11) property-tested; CIT and
  floorplan reconciliations green; 8300 gate cannot be bypassed.

## Tranche 4 — Accounting completion & Migration

- AP payments (check/ACH), AR statements, bank rec, card clearing,
  departmental financial statements, absorption, budgets, period close
  workflow, OEM statement mapping, 1099s, payroll export.
- Migration framework (staging, mappers, dedupe, reconciliation, archive)
  + cutover runbook rehearsal on a synthetic "legacy" dataset.
- **Gate:** full synthetic dealership month (parts+service+units+F&I)
  closes with zero manual reconciling entries; migration rehearsal reaches
  $0.00 variance.

## Tranche 5 — Storage, Rentals, E-commerce, Shipping

- Storage contracts, yard/rack map, deferred revenue, launch queue;
  rentals with deposits/holds, damage, fleet depreciation,
  rental-to-sale (P-19); parts webstore/marketplace sync; drop-ship;
  shipping labels/tracking.

## Tranche 6 — Agent fleet & Integrations breadth

- Packing-slip OCR receiving, status & appointment desk, warranty
  pre-auditor, reconciliation & margin watchdog brief, parts chaser,
  speed-to-lead, stip collector; agent evals & dashboards.
- Distributor connectors (stock locator, EDI/API ordering), EPC
  tag-and-transfer, more lenders/products, STAR-aligned public API +
  webhooks.

## Tranche 7 — Design partner GA

- 3–5 design-partner cutovers; SOC 2 Type II audit window;
  pen test; Canada jurisdiction pack (GST/HST, CASL, FINTRAC) planning.

## Cross-cutting tracks (every tranche)

Security & compliance · performance budgets · accessibility · docs kept in
sync (AGENTS §5) · kernel proofs for every new invariant · synthetic data
only.

## Parity matrix (capabilities required for drop-in replacement)

| Capability area | Research | Tranche | Agent enhancement |
|---|---|---|---|
| Parts counter, pricing, supersessions | R-01 | 1 | price-file anomaly agent |
| Purchasing, receiving, special orders | R-01 | 1 | OCR receiving, parts chaser |
| Counts & replenishment | R-01 | 1 / 5 | count planner, suggested orders |
| Customers, CRM, campaigns | R-04, R-08 | 2 | speed-to-lead, follow-ups |
| Service ROs, scheduling, time clock | R-03 | 2 | voice-to-RO, status desk |
| Warranty | R-03 | 2 | pre-auditor |
| Units, floorplan, trades | R-02 | 3 | floor cliff alerts, aged pricing |
| Deals, F&I, documents, credit | R-04 | 3 | desking assistant, stip collector |
| Compliance (8300, OFAC, consent, Safeguards) | R-08 | 2–3 | kernel-enforced gates |
| GL, AP, AR, banking, statements | R-06 | 1 / 4 | watchdog, close assistant |
| Payroll interface, commissions | R-06 | 4 | — |
| Storage, rentals | R-05 | 5 | slot optimizer, damage diff |
| E-commerce, marketplace, shipping | R-05 | 5 | listing fixer, exception handler |
| Mobile service & counting | R-09 | 2 / 1 | voice capture |
| Multi-store, multi-entity | R-06, D-SEC | 0–4 | — |
| Integrations & open API | R-07 | 1–6 | — |
| Migration & export | R-10 | 4 | dedupe assistant |
| Reporting | R-06 | 4 | morning brief |
