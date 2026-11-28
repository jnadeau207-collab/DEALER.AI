# Dealer.AI Delivery Roadmap

Dates and staffing are not invented. Estimate after discovery, pilot selection, architecture spikes, and capacity planning. Every tranche includes product, engineering, QA, security, migration, documentation, and dealer acceptance.

## T0 — Discovery and executable specification
Deliver pilot vertical/store; role interviews; day-in-life maps; glossary; capability traceability; accounting workshop; tax/entity model; permissions matrix; integration inventory; sample migration data; ADRs; risk register; measurable outcomes.
Exit: every P0 requirement has owner, rationale, workflow, evidence confidence, acceptance test, dependency. Accounting owner signs off model. Pilot owner approves scope.

## T1 — Platform foundation
Deliver tenant/entity/location; identity; RBAC/context policy; audit; configuration; documents; API conventions; outbox; observability; CI/CD; backup/restore; import framework.
Exit: tenant isolation, scoped support, MFA, sensitive access audit, restore drill; modules cannot bypass foundation.

## T2 — Financial and inventory kernel
Deliver chart of accounts, journal engine, AP/AR, deposits, applications, catalog, suppliers, bins, stock ledger, reservations, POs, receiving, serialized units, cost layers.
Exit: balanced journals, subledger reconciliation, concurrency, partial receipt, valuation, opening-balance tests.

## T3 — CRM, counter sales, purchasing
Deliver contacts/timeline, leads/opportunities, tasks/calendar, price books, quotes, invoices, tenders, cash drawer, special orders, vendor ordering, returns, transfers.
Exit: counter sale, PO, special order, partial receiving, returns pass with correct stock/accounting.

## T4 — Service and fixed operations
Deliver intake, estimate versions, customer approval, dispatch, technician schedule/time, parts request/issue/return, RO billing, QC, pickup/delivery, unit history.
Exit: customer-pay, internal, mixed warranty RO reconcile labor, stock, receivables, GL.

## T5 — Unit sales and F&I
Deliver deal desk, appraisal/trade, cost stack, rebates/holdbacks, menu, forms, provider integrations, funding, commissions, delivery packet.
Exit: deal-to-delivery reconciles unit cost, inventory, receivables, deposits, revenue, tax, funding, commission; permissions verified.

## T6 — Warranty, rental, commerce
Deliver claims/settlements, service contracts, rental fleet/agreements, channel order ingestion, pick/pack/ship, tracking, RMA.
Exit: lifecycle/settlement tests pass and provider/channel reconciliation works.

## T7 — Workforce, analytics, mobile
Deliver time clock, leave/expenses, payroll provider, owner dashboards, reports, mobile check-in, barcode, photos, signatures, receiving, cycle counts.
Exit: labor/payroll reconcile; device acceptance; reports tie to source.

## T8 — Agent capabilities
Deliver read-only retrieval, sourced summaries, draft preparation, policy engine, approval queue, bounded actions, action audit, model governance, red-team suite.
Exit: no tenant/permission escape; consequential actions approval-gated; idempotency; sourced answers; measured time/error reduction.

## T9 — Vertical packs and scale
Deliver vertical templates, attributes, forms, supplier/manufacturer connectors, multi-entity groups, migration factory, performance, onboarding/support.
Exit: multiple verticals and dealer configurations deploy without code forks; SLOs and migration signoff achieved.

## Priority
P0 correctness/security/migration/accounting/inventory/audit/tenancy/daily pilot workflows. P1 service depth, unit sales, integrations, reporting. P2 F&I depth, warranty, rental, commerce, mobile offline, advanced analytics. P3 broad vertical packs, marketplaces, high-autonomy agents.

No tranche completes on UI alone. Require end-to-end tests, invariants, reconciliation, permissions, observability, runbooks, and dealer sign-off.
