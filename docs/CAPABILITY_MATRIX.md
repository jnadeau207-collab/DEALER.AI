# Dealer.AI Capability Matrix

Status vocabulary: Planned, Validated, Implemented, Accepted. No item is Accepted without passing evidence and dealer sign-off.

| Domain | Capability | Acceptance outcome | Priority |
|---|---|---|---|
| Platform | Tenant/entity/location | Isolation, consolidated/separate ledgers, scoped roles | P0 |
| Platform | Configuration | Versioned tax, numbering, accounts, forms, prices, approvals | P0 |
| Identity | Authorization | Server-side contextual access and separation of duties | P0 |
| Audit | Activity history | Actor, before/after, reason, source, correlation, policy | P0 |
| CRM | Contacts/relationships | Dedupe, merge lineage, timeline, consent | P0 |
| CRM | Leads/opportunities | Pipeline, tasks, follow-up, appointments, conversion | P1 |
| Communications | Email/SMS/phone | Consent, templates, delivery, retry, opt-out, audit | P1 |
| Catalog | Parts/suppliers | Cross-reference, fitment, supersession, barcode, pricing | P0 |
| Catalog | Price files | Stage, map, validate, diff, approve, rollback | P1 |
| Inventory | Stock ledger | Immutable movement, balances, reservations, bins, transfers | P0 |
| Inventory | Counts | Blind count, variance approval, audit, posting | P0 |
| Purchasing | Purchase orders | Approval, supplier send, acknowledgement, partial receipt | P0 |
| Purchasing | Special orders | Customer link, deposit, vendor status, receipt, notification | P1 |
| Units | Serialized units | Identity, cost stack, title, status, location, history | P0 |
| Units | Transfers | Paired movements and inter-entity accounting | P1 |
| Sales | POS/invoices | Quote/order/fulfillment/invoice/tender/returns | P0 |
| Sales | Cash drawer | Shift, tender match, over/short, close | P1 |
| Deals | Deal desk/trades | Multi-unit, appraisal, cost, deposits, trade acquisition | P1 |
| F&I | Forms/menu | Versioning, consent, provider exchange, signed packet | P2 |
| Service | Repair orders | Intake, estimate, approval, dispatch, parts, labor | P0 |
| Service | Technician operations | Capacity, time, job attribution, productivity | P1 |
| Service | Customer authorization | Exact version, scope, amount, timestamp, evidence | P0 |
| Warranty | Claims/settlements | Eligibility, authorization, evidence, receivable, settlement | P2 |
| Rebates | Incentives/holdbacks | Accrual, claim, receipt, variance reconciliation | P2 |
| Rental | Fleet/agreements | Availability, inspection, meter, deposits, damage, charges | P2 |
| Commerce | Channel orders | Ingest, dedupe, reserve, fulfill, ship, sync | P2 |
| Shipping | Pick/pack/ship/RMA | Scan validation, labels, carrier events, returns | P2 |
| Accounting | General ledger | Balanced immutable journals, periods, dimensions, reversals | P0 |
| Accounting | AP/AR | Open items, credits, applications, aging, reconciliation | P0 |
| Accounting | Banking | Deposits, checks, transfers, reconciliation | P1 |
| Accounting | Reporting | Trial balance, P&L, balance sheet, cash flow, drill-through | P0 |
| Workforce | Time/payroll | Approval, provider exchange, reconciliation, adjustments | P2 |
| Documents | Files/signatures | Versioning, access, retention, audit, legal hold | P1 |
| Analytics | Management reporting | Consistent metrics, freshness, filters, drill-through | P1 |
| Integration | API/webhooks | Versioned contracts, scopes, idempotency, replay, sandbox | P1 |
| Integration | Partner adapters | Mapping, health, retries, reconciliation | P1 |
| Migration | Data conversion | Mapping, validation, balances, parallel run, rollback | P0 |
| Agents | Read-only copilot | Permission-aware sourced answers and as-of time | P1 |
| Agents | Drafting | Prepared actions with validation and review | P1 |
| Agents | Bounded execution | Policy-limited actions and verified result | P2 |
| Agents | Consequential actions | Approval, audit, idempotency, reversal path | P2 |

## Mandatory end-to-end scenarios
1. Parts sale: customer, part, price/tax, reservation, split tender, invoice, stock decrement, revenue/tax/COGS, drawer and GL reconciliation.
2. Special order: customer demand, deposit, PO, partial receipt, allocation, notification, fulfillment, deposit application, liability and inventory reconciliation.
3. PO receiving: full/partial/damaged receipt, freight, invoice match, AP, payment, accrual and stock valuation.
4. Unit acquisition/deal: receive serial unit, inspect, cost stack, trade appraisal, deal, deposit, funding, documents, delivery, sale/cost posting, trade inventory.
5. Customer-pay RO: check-in, concern/photos, estimate, exact approval, dispatch, parts, labor, QC, invoice, payment, unit history, GL.
6. Mixed-pay/warranty RO: customer/manufacturer/internal split, claim authorization, work, evidence, receivable, partial settlement, variance allocation.
7. Rental: availability, deposit, checkout, return/damage, final charges, settlement, maintenance hold, utilization.
8. Web order: idempotent ingest, reservation, scan/pick, split package, label, carrier acceptance, channel/customer update, RMA/refund.
9. Daily close: drawers, deposits, processor clearing, bank, AP/AR, inventory control, subledgers, exceptions, period lock.
10. Agent workflow: sourced work-queue summary, draft action, approval request, policy-limited execution, result verification, audit.
11. Inter-location transfer: transfer, in-transit, receipt, discrepancy, inter-entity postings.
12. Migration: raw extract, mapping, duplicate resolution, totals, parallel run, final delta, sign-off, rollback readiness.

Every capability links to requirement ID, evidence, actor/permission, aggregate/state, command/event, financial/inventory effect, exceptions, test, telemetry, owner, and migration/export impact.
