# Dealer.AI — Master Product and Engineering Plan

**Product:** Dealer.AI  
**Category:** Multi-tenant dealership operating system (DMS + CRM + ERP + fixed operations + commerce + governed agent platform)  
**Status:** Foundational specification; assumptions and implementation choices require validation  
**Method:** Clean-room requirements engineering from legitimate dealership workflows, public information, regulatory guidance, and dealer validation. No copying of proprietary source code, private schemas, private APIs, or customer data.

## 0. Executive decision

Build a complete operating system for independent and specialty dealerships. Dealer.AI connects customer relationships, leads, parts, serialized units, suppliers, purchasing, counter sales, deals and F&I, service and repair orders, warranty and claims, rentals, shipping/e-commerce, accounting, payroll/workforce, communications, reporting, and integrations.

The differentiator is controlled, auditable, agent-native execution. Every important business operation is a typed domain command. Employees, approved integrations, workflows, and AI agents share the same validation, permission, approval, audit, and idempotency layers. Agents observe, explain, draft, recommend, and execute bounded actions. They are never an alternate source of truth.

Build in dependency order. Identity, tenancy, audit, accounting, inventory, transaction semantics, and migration foundations precede broad feature expansion. A capability is complete only when the entire workflow, exception paths, financial effects, permission checks, reconciliation, and operational support are verified.

## 1. Product outcomes and principles

1. One operational truth: linked customer, unit, part, order, repair order, invoice, payment, document, and accounting records.
2. Financial correctness: balanced, immutable, attributable journals with traceable reversals and reconciled subledgers.
3. Inventory correctness: distinct on-hand, available, reserved, allocated, committed, on-order, in-transit, damaged, quarantined, consigned, and backordered quantities.
4. Serialized-unit lifecycle: identity, ownership, location, status, cost stack, accessories, documents, service, rental, sale, title, and disposition history.
5. Configurable operations: entities, locations, departments, taxes, accounts, forms, numbering, pricing, labor rates, attributes, and approval policies without code forks.
6. Audit by default: actor, tenant, timestamp, source, reason, before/after, correlation, related documents, and policy decision for material events.
7. API before automation: UI, integration, and agent actions share the same domain command path.
8. Human control: approval queues, thresholds, holds, reversals, and exceptions are first-class.
9. Portable data: complete export of master data, documents, attachments, operational history, and financial history.
10. Operational resilience: observable jobs, durable event delivery, tested backups, recovery objectives, and support diagnostics.
11. Measurable value: reduced transaction time, duplicate entry, inventory discrepancies, customer response delay, and manual reconciliation.

## 2. Market and scope

### Initial verticals
Powersports and motorcycles; outdoor power equipment/lawn and garden; agriculture and compact equipment; golf cars; marine and marinas; RVs and trailers; construction/specialty equipment; independent used-unit dealerships.

A shared core supports vertical packs. Packs provide terminology, unit attributes, document templates, tax/configuration defaults, workflows, integrations, and reporting presets. They must not fork core business logic.

### Initial customer
Independent single-store and small dealer groups with a parts counter, service department, serialized major units, and meaningful accounting requirements. Multi-location and multi-entity are architectural requirements even if the pilot is narrow.

### Deferred unless pilot requires
OEM-certified franchise automotive programs; captive lending; full payroll tax filing engine; payment processing as a regulated provider; credit bureau, insurer, or warranty underwriter functions; autonomous high-risk credit/legal/tax decisions; unrelated general ERP functionality. Provide integration seams, not false claims.

## 3. Complete product scope

### 3.1 Platform, organization, configuration
Tenant → legal entity → location → department → warehouse/bin. Distinguish operational locations from legal entities and ledgers. Support EIN/tax identity, fiscal year, currency, accounting periods, tax jurisdictions, bank accounts, departments, service bays, webstores, calendars, holidays, business hours, feature entitlements, locale/time zone, retention, numbering, templates, and approval policies. Configuration is versioned, previewable, approvable, effective-dated, and reversible. Include import/export, backup/restore, audit search, data portability, and scoped support access.

### 3.2 Identity and workforce authorization
Users, employees, teams, roles, permission bundles, service accounts, locations, departments, and delegated approvers. RBAC plus contextual policy based on action, amount, entity, location, department, record sensitivity, workflow state, period status, consent, and approval. MFA, SSO-ready identity, session controls, device history, recovery, break-glass access, and separation of duties across create/approve/post/pay/reconcile/close. Restricted technician and time-clock roles. Enforce server-side across commands, queries, exports, files, search, and agents.

### 3.3 CRM and customer lifecycle
Person and organization records; contact methods, addresses, relationships, household/company links, tax status, preferences, and consent. Duplicate detection, merge preview, survivorship rules, and permanent lineage. Leads, sources, campaigns, prospects, opportunities, pipeline, interested units, trade details, tasks, callbacks, appointments, and activities. Unified timeline of calls, emails, texts, visits, quotes, deals, invoices, payments, service, rentals, warranty, portal actions, and documents. Customer segments, campaigns, surveys, event invitations, service reminders, and delivery analytics. Account profile, price level, AR status, purchase history, owned units, and service history. Secure customer portal for estimates, approvals, documents, ticket/order status, appointments, and permitted payments. Consent is channel-specific, timestamped, source-attributed, and checked at send time.

### 3.4 Catalog, parts, product data
Manufacturers, brands, suppliers, categories, product families, SKUs, part numbers, aliases, barcodes, images, descriptions, fitment, applications, supersession graph, alternates, obsolete/NLA state, kits, assemblies, cores, and vendor cross references. Cost/list/retail/MAP/wholesale/customer-specific/quantity-break/promotional/location price books. Supplier lead times, minimums, order multiples, freight, terms, and availability. Price-file ingestion includes schema mapping, staging, validation, diff preview, approval, rejection report, version history, and rollback. Price overrides require reason, permission, and audit.

### 3.5 Inventory and purchasing
Warehouses, locations, bins, stock status, transfers, receiving, cycle counts, physical inventory, adjustments, returns bins, cores, consignment, quarantine, and damaged goods. Immutable movement ledger; balances are projections. Reservations and allocations use concurrency control and expiration. Availability-to-promise has transparent inclusion rules. Reorder points, min/max, seasonal demand, turns, lost sales, forecasts, suggested orders, and vendor performance. Purchase orders for stock, special order, major unit, sublet, supplies, and expenses. Vendor acknowledgement, partial receipts, over/under receipt, damage, backorders, invoice match, credits, returns, and landed cost. Special orders link customer demand, deposit/authorization, promised date, vendor status, receipt, notification, allocation, cancellation, and supplier liability. Transfers have in-transit state and paired source/destination records.

### 3.6 Serialized major units
VIN/serial/HIN, manufacturer, model, year, category, trim, condition, color, engine/specifications, odometer/hours, photos, and documents. Acquisition via PO, trade-in, consignment, transfer, rental fleet, or approved opening record. Cost stack separately tracks invoice, freight, setup, accessories, fees, labor, rebates, holdbacks, floorplan interest, and other landed costs. Track ownership/entity, location, status, floorplan lender/payoff, title/MSO, lien, recall/campaign, warranty, and registration. Lifecycle: planned, ordered, in transit, received, inspection/PDI, available, reserved, demo, rental, service hold, sold pending delivery, delivered, returned, consigned, wholesale, disposed. Trade-in creates a new acquisition; it never overwrites historical unit identity. Cross-entity transfers create paired inventory/accounting events. Full unit history records acquisition, movement, accessories, repairs, rental, deal, delivery, return, and disposition.

### 3.7 Sales, POS, invoices, cash drawer
Counter sale, quote, sales order, invoice, deposit, layaway, special order, parts sale, unit sale, service invoice, rental invoice, and web order. Bill-to/ship-to, salesperson, department, location, discounts, fees, freight, tax, cores, tenders, terms, and customer PO. Quote → order → reserve/pick → fulfill → invoice → tender/application → close. Partial fulfillment, backorder, split shipment, exchange, return, refund, credit memo, and pre-post void. Cash drawer open/close, float, cash-in/out, shift handoff, tender reconciliation, over/short, cashier limits, and audit. Hosted/tokenized payments; no raw card storage. Posted invoice freezes descriptions, prices, tax, discounts, and terms.

### 3.8 Deal desk and F&I
New/used/consignment/multi-unit deals; trade appraisal, valuation, multiple trades, accessories, packages, fees, taxes, rebates, discounts, deposits, and lender payoff. Worksheet, menu, payment estimates, finance options, lender submission, stipulations, approval, funding, reserve, commissions, and chargebacks. Service contracts, GAP, insurance, maintenance, protection products, and jurisdiction-specific forms where supported. Versioned forms and immutable signed packets; signature evidence references exact document version. Credit/prequalification only through authorized providers and customer-consented workflows. Minimize, segregate, encrypt, and audit sensitive data. Agents never make lender decisions or promise approval. Delivery gates enforce required documents, title, payment, lender status, and safety checks. Unwind, rescission, chargeback, and funding reversal are controlled workflows.

### 3.9 Service and fixed operations
Appointments/walk-ins, check-in, concern, unit condition, meter, photos, voice notes, signatures, and disclaimers. Repair order with jobs/operations, labor, parts, sublet, fees, tax, technician, promised date, priority, and authorization ceiling. Estimate revisions are immutable; approval references exact version and amount. Technician dispatch, skills, capacity, schedule, time clock, flat-rate/actual time, job attribution, productivity, and exceptions. Parts request, pick, stage, deliver, return, substitute, special order, and job-level consumption. Customer-pay, internal, warranty, policy, and mixed-pay work with distinct bill-to allocation. Quality control, ready notification, pickup/delivery, loaner/rental, invoice, payment, and follow-up. Internal work, PDI, reconditioning, setup, sublet, campaigns, recalls, service contracts, and maintenance plans. Complete unit and technician history.

### 3.10 Warranty, service contracts, rebates, claims
Provider/manufacturer programs, coverage, eligibility, labor/parts rates, authorization, deductible, expiry, and claim rules. Claim lines for labor, parts, fees, taxes, sublet, evidence, and attachments. Draft, eligibility, authorization, work, submission, pending, approved/partial/denied, receivable, remittance, dispute, resubmission, and close. Supplemental claims, settlement variance, write-off, and chargeback. Rebates, incentives, holdbacks, co-op, vendor credits, accrual, claim, receipt, and application. Prevent duplicate claims and recognition; reconcile settlements to claims and ledger.

### 3.11 Rental and fleet
Rental assets, rates, calendars, availability, deposits, agreements, taxes, waivers, eligibility, inspections, and utilization. Reservation, checkout, active rental, extension, return, inspection, damage, late fees, final charges, settlement, and close. Prep/cleaning/maintenance buffers, meter/fuel/condition readings, photos, and signatures. Rental assets move into/out of sale inventory only through controlled disposition.

### 3.12 Shipping, fulfillment, e-commerce
Channel catalog/listing publication, inventory feed, order ingestion, deduplication, acknowledgement, cancellation, and status sync. Pick waves, barcode verification, packing, multi-box shipments, labels, rates, carrier handoff, tracking, partial shipment, and RMA. Carrier events update fulfillment and customer timeline. Channel SKU mapping, pricing, stock buffers, sync cursors, rate limits, retries, dead letters, and reconciliation. Preserve external IDs, source, payment responsibility, tax source, and provider correlation. Shipment confirmation requires carrier acceptance or documented override.

### 3.13 Accounting and financial operations
Double-entry GL, chart of accounts, journals, periods, departments, entities, locations, dimensions, posting rules, and statements. AP invoices, PO match, credits, terms, due dates, payment batches, checks/ACH, voids, aging. AR invoices, finance receivables, customer payments, deposits, applications, credits, refunds, statements, aging. Warranty/rebate/vendor receivables, customer/rental deposits, and other subledgers. Checking, deposits, withdrawals, checks, transfers, bank imports, reconciliation, petty cash, cash drawer, expenses, recurring bills, fixed assets, depreciation, budgets, and close. Configurable inventory costing. Department gross profit with centrally defined formulas. Trial balance, balance sheet, P&L, cash flow, GL detail, AP/AR aging, sales tax, inventory valuation, gross profit, and exceptions. No posted journal edit/delete; corrections are compensating entries. No silent backdating into locked periods.

### 3.14 Payroll, time, workforce
Employee setup, pay classes, hourly/salary/commission/flat-rate rules, departments, schedules, clock events, approvals, leave, holidays, and exceptions. Technician labor links to jobs and reconciles to payroll time. Payroll runs, deductions, benefits, employer costs, provider exports, accepted/paid status, adjustments, and reconciliation. Expense reports, receipts, policies, approvals, reimbursements, and ledger posting. Integrate qualified payroll providers initially; do not claim full payroll tax filing unless implemented and validated.

### 3.15 Communications, calendar, documents
Calendar by employee, department, location, and resource; appointments, tasks, reminders, recurrence, and availability. Email, SMS, phone/VOIP, internal messaging/presence, approved templates, inbound parsing, and activity log. Consent, opt-out, channel policy, delivery state, retries, and send evidence. Document vault for customer, unit, deal, RO, claim, employee, and accounting records; versioning, signatures, retention, legal hold, access policy, malware scan, and immutable evidence. Customer portal and ticketing.

### 3.16 Reporting and analytics
Owner dashboards for sales, gross, cash, AP/AR, inventory, unit aging, department profitability, open deals, RO backlog, technician efficiency, warranty receivables, rental utilization, and exceptions. Work queues for open POs, late special orders, parts holds, unscheduled ROs, unapproved estimates, funding holds, unshipped orders, and reconciliation differences. Drill-through to source; saved filters; scheduled reports; export; permission-aware data. Metric definitions centrally versioned. Every result includes as-of time, filters, entity/location scope, and provenance. Analytics is never a second mutable source of truth.

### 3.17 Integration hub
Supplier/manufacturer catalogs, price files, availability, electronic PO, webstores, marketplaces, websites/leads, parts catalog/fitment, carriers, payments, banks, tax, credit, lenders, F&I, e-signature, payroll, email/SMS/VOIP, document storage, and accounting exports. Credential vault, tenant-scoped connections, consent, provider health, rate limits, retries, backoff, idempotency, replay, webhook signature verification, reconciliation, adapter tests, public API, sandbox, partner onboarding, and versioning.

### 3.18 Agent-native operations
Read-only copilot with source-linked answers, freshness, filters, and drill-through. Draft quote, follow-up, estimate, PO, claim, shipment plan, and reconciliation notes. Bounded low-risk execution: create task, schedule approved follow-up, reserve stock under policy, send approved template. Approval-gated consequential actions: refund, send PO, adjust inventory, submit sensitive application, post invoice/journal, finalize payroll, close period. Agents declare identity, tenant, purpose, tools, sensitivity, side effects, reversibility, policy class, and approval. Defend against prompt/tool injection; validate sources; verify results. No raw SQL, unrestricted admin APIs, hidden actions, or privilege escalation.

## 4. Architecture

### Recommended shape
Start with a modular monolith with strict bounded contexts. Split services only after measured scale, independent deployment needs, fault isolation, or team ownership justify it. Premature microservices complicate financial and inventory consistency.

- Web: TypeScript, accessible responsive application, keyboard-first, high-density desktop workflows, mobile-ready task surfaces.
- Mobile: PWA first; native wrappers only for camera, barcode, offline, push, or device APIs that justify them.
- Backend: typed domain application, explicit command handlers, query services, policies, and transactional persistence.
- Database: PostgreSQL with relational constraints, tenant isolation, migrations, and audited write paths.
- Search: permission-filtered derived index, rebuildable from source.
- Documents: encrypted object storage, metadata, malware scanning, signed access, retention, and legal hold.
- Events: transactional outbox, durable queue, idempotent consumers, retry, replay, and dead-letter operations.
- Analytics: read models/warehouse from committed events.
- Observability: structured logs, traces, metrics, audit, tenant-aware diagnostics, and business correlation IDs.

### Bounded contexts
Identity/access; tenant/organization/configuration; CRM/communications; catalog/product data; inventory/purchasing; serialized units; sales/POS/invoicing/payments; deals/F&I; service/technician operations; warranty/claims/rebates; rental/fleet; shipping/commerce; GL/accounting; payroll/workforce; documents/signatures; reporting/analytics; integration hub; agent runtime/policy.

Each context owns its write model and invariants. Cross-context writes use explicit workflows, not arbitrary table updates.

### Consistency model
Strong consistency within business transaction and journal posting. Transactional outbox commits with source changes. Eventual consistency is explicit in projections and external providers. Every external command/callback has idempotency. Mutable aggregates use optimistic version checks. Sagas coordinate deal funding, PO receiving, claims, and fulfillment. Reconciliation detects missing/duplicate events and drift. Poison messages enter visible dead-letter queues.

### Domain command envelope
Every command carries command ID, tenant/entity/location, actor/service identity, authorization context, aggregate ID, expected version, idempotency key, schema version, reason/source, correlation ID, timestamp, and typed payload. Server validates regardless of caller. Return typed success or typed rejection.

### Core entities
Tenant, LegalEntity, Location, Department, Warehouse, Bin, TaxJurisdiction, FiscalPeriod; User, Employee, Role, Permission, ApprovalPolicy, ServiceAccount; Contact, ContactMethod, Address, Relationship, Consent, Activity, Lead, Opportunity, Task, Appointment; Manufacturer, Supplier, Product, Part, PriceBook, PriceFileImport, Supersession, Fitment, Kit, Assembly; InventoryMovement, InventoryBalanceProjection, Reservation, Allocation, Transfer, Count, Adjustment; Unit, UnitAttribute, UnitCostComponent, UnitStatusHistory, UnitDocument, UnitOwnership, TradeAppraisal; PurchaseOrder, PurchaseOrderLine, Receipt, VendorInvoice, VendorCredit, VendorPayment; Quote, SalesOrder, Invoice, InvoiceLine, Payment, PaymentApplication, Refund, Deposit, CashDrawerSession; Deal, TradeIn, FIMenu, LenderSubmission, FundingEvent, DealDocument, Commission; ServiceOrder, ServiceJob, EstimateVersion, Authorization, TechnicianAssignment, LaborEntry, PartsRequest, PickupDelivery; WarrantyContract, WarrantyClaim, ClaimLine, ClaimSubmission, ClaimSettlement, Rebate, Holdback; RentalAsset, RentalReservation, RentalAgreement, Inspection, RentalCharge; Webstore, ChannelListing, ExternalOrder, PickWave, Package, Shipment, ShipmentEvent, RMA; Account, Journal, JournalLine, PostingRule, BankAccount, BankTransaction, Reconciliation, Budget, FixedAsset; PayrollRun, TimeEntry, LeaveRequest, ExpenseReport, ExpenseLine; Document, DocumentVersion, Signature, Message, CommunicationEvent; IntegrationConnection, ExternalIdentifier, WebhookSubscription, WebhookDelivery, ImportJob, ExportJob; AuditEvent, OutboxEvent, AgentRun, AgentAction, ApprovalRequest, PolicyDecision.

Critical accounting, tax, inventory, consent, and authorization fields are typed and queryable, not stored solely in arbitrary JSON.

## 5. Universal invariants

### Financial
Every posted journal balances per ledger/currency; source and journal link bidirectionally; posting is atomic/idempotent; posting rule version, effective date, actor, dimensions, and source persist; subledgers reconcile to GL; locked periods reject ordinary writes; reversals are new journals; payment applications cannot exceed unapplied balances; refunds cannot exceed eligible settled amounts; deposits remain liabilities until configured recognition; tax rule/provider evidence is retained.

### Inventory
Quantity changes only through immutable movements; reservations/allocations cannot exceed availability under concurrency; receipts support partial/damaged/discrepant/backordered and duplicate cases; transfers track in-transit and loss/damage; costing is configured/versioned; negative inventory is disabled by default and exceptions are permissioned and reconciled; physical counts create variance workflows, never silent overwrites.

### Workflow and evidence
No transition without authorized command and guards. Customer approval references exact estimate/document version, scope, amount, and time. No delivery with unresolved required documents, payment, title, safety, or funding gates. No outbound communication without consent/opt-out check. No shipment without carrier acceptance or auditable override. No payroll close without approved time and provider reconciliation. No financial close while blockers remain.

## 6. Security, privacy, and compliance
Security controls are product requirements, not marketing claims. See SECURITY_AND_PRIVACY.md. Legal applicability depends on dealer activities, data, jurisdiction, and providers; counsel and qualified assessors validate obligations. Product controls do not by themselves guarantee legal compliance.

## 7. Delivery operating model
Every capability has an owner, workflow map, data contract, policy, acceptance criteria, telemetry, support procedure, and migration impact. Architecture decisions are recorded. Releases are feature-flagged, observable, reversible where possible, and supported by migration/rollback plans. Pilot dealers validate workflows and reconciliation. Support is least-privilege and audited.

## 8. Definition of done
Production pilot requires: tenant/permission isolation; end-to-end workflows for actual roles; balanced accounting and reconciled subledgers; inventory movement/reservation/valuation reconciliation; signed migration totals; retry/replay without duplicate effects; audited sensitive access and consequential actions; backup restore and incident rehearsal; no unresolved critical/high security defects; support/onboarding/training/rollback readiness; agent policy/red-team success; dealer acceptance and measurable value.

A system is not complete because modules have menu items. It is complete when a dealership can operate covered departments, reconcile books and inventory, understand exceptions, recover from failures, and export data without hidden manual repair.


## 9. Expanded specification index and evidence-backed decisions

The initial product scope above is now supplemented by implementation-grade artifacts. These documents are normative together; conflicts must be resolved through an ADR and traceability update.

- [Canonical dealership workflows](DEALER_WORKFLOWS.md): complete parts, special order, purchasing, unit lifecycle, service, warranty, close, commerce, rental, and exception paths.
- [Data architecture](DATA_ARCHITECTURE.md): identity, tenant/entity dimensions, immutable facts, projections, money/quantity types, transaction boundaries, concurrency, RLS, retention, and reconciliation.
- [Integration blueprint](INTEGRATION_BLUEPRINT.md): provider adapter contract, connection lifecycle, inbound/outbound processing, webhook security, provider families, and partner certification.
- [Security/privacy/compliance control catalog](CONTROL_CATALOG.md): mapped product controls for GLBA/Safeguards, FCRA, PCI, CAN-SPAM/TCPA, E-SIGN, IRS recordkeeping, and secure development.
- [Agent governance](AGENT_GOVERNANCE.md): autonomy classes, tool contract, trust boundaries, approval protocol, data/model governance, evaluation, and kill switch.
- [Operations and SRE](OPERATIONS_AND_SRE.md): SLOs, observability, reliability, backups, incident response, support access, and operational readiness.
- [Research register](RESEARCH.md): primary-source evidence, implications, limits, and unresolved validation questions.

### 9.1 Architecture decisions strengthened by research

**Tenant isolation is a multi-layer control.** Tenant identity is derived from authentication, authorization is evaluated in application/domain services, and database row security is defense in depth. Jobs, exports, search, analytics, files, caches, and agent retrieval are in scope. Runtime roles must not own tables or possess bypass privileges. PostgreSQL documents that row security is table-specific and table owners ordinarily bypass policies; tests must use actual runtime roles.

**Concurrency is a correctness property.** Reservation, allocation, payment application, numbering, serial-unit availability, and close operations use database constraints, locks, or serializable transactions as appropriate. Serialization failures are expected control flow, not data corruption; retry is bounded and idempotent.

**Financial and inventory records are append-only facts.** Posted journals, stock movements, approvals, signatures, provider settlements, and audit events are not edited in place. Corrections are compensating events with explicit links. Projections can be rebuilt and cannot silently override authoritative records.

**Sensitive information is purpose-bound.** Credit/F&I and payment data have separate classification and access controls. FCRA permissible purpose is not interchangeable with ordinary CRM access. Payment tokens reduce stored data but do not alone establish PCI scope exclusion.

**Consent is channel- and purpose-specific.** Email classification depends on primary purpose; SMS/voice controls are separate and jurisdiction-sensitive. Consent and suppression are rechecked immediately before send. Provider acceptance is not equivalent to customer receipt or reading.

**Electronic signature evidence is more than an image of a signature.** Preserve document version/hash, signer identity evidence, consent and disclosures, timestamps, event history, and reproducible record. Consumer electronic disclosure rules require additional process beyond generic signature capture.

**Compliance is a configurable control framework, not a blanket product claim.** The applicability of GLBA/Safeguards, used-car disclosures, privacy, FCRA, PCI, communications, retention, and employment rules depends on dealer activity and jurisdiction. Dealer.AI supplies controls and evidence; dealer counsel and assessors validate legal obligations.

### 9.2 Product requirement traceability
Every requirement must be tagged with:
- Requirement ID and outcome.
- Target vertical, dealer size, jurisdiction, and user role.
- Evidence class (A/B/C/D), source/date, confidence, and unresolved question.
- Aggregate, state transition, command, event, and API contract.
- Permission, approval, consent, and segregation-of-duties policy.
- Financial journal, subledger, inventory, tax, and document effects.
- Positive, negative, concurrency, retry, migration, security, and E2E tests.
- Telemetry, support runbook, data retention/export, and migration impact.
- Owner, priority, release target, and dealer acceptance evidence.

### 9.3 Scope boundary and implementation discipline
This plan describes intended product behavior, not implemented functionality. No API adapter is considered available until the provider's current documentation, contract, sandbox, certification, and production support are verified. No regulatory feature is represented as legal advice or compliance certification. No workflow is accepted solely because a screen or menu exists. P0 pilot scope is selected with a named dealer and accounting owner; the complete product remains modular and staged.
