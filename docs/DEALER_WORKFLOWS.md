# Dealer.AI Canonical Dealership Workflows

## Purpose
Specify the complete operational path across departments. Each workflow is a coordinated set of domain commands with explicit ownership, evidence, accounting effects, inventory effects, exceptions, and customer communication. This document is a workflow baseline; dealer-specific SOPs and accounting policies must be validated before implementation.

## 1. Parts counter sale
**Actors:** counter associate, parts manager, cashier.  
**Preconditions:** active location/department; customer or walk-in policy; valid catalog item; current price/tax rules; cashier authorization.

1. Search by SKU, OEM part number, alias, barcode, description, fitment, supersession, or VIN/serial where supported.
2. Show location/bin quantities with clear distinction between physical on-hand, reserved, available-to-promise, damaged, in-transit, and on-order.
3. Resolve customer, account price level, tax exemption evidence, and applicable consent/preferences.
4. Create quote with immutable price/tax snapshot and expiration; enforce discount and override policy.
5. Accept order; atomically reserve eligible stock or identify backorder/special order.
6. Pick/scan items; reject wrong SKU, wrong supersession, wrong bin, and duplicate scan.
7. Calculate tender split, tax, freight, core deposit, fees, discounts, and account terms.
8. Post invoice, stock movement, COGS/revenue/tax, AR or tender, and outbox event atomically.
9. Close drawer/processor settlement separately; reconcile invoice tenders to cash/card/bank.
10. Return/refund uses original invoice lines, return condition/bin, restocking policy, and tender limits.

**Exceptions:** price-file update during quote; unavailable stock; customer changes quantity; split tender; declined card; tax exemption expired; return to vendor; core not returned; offline counter; invoice posted in wrong period.

**Acceptance:** invoice total equals lines/tax/fees/discounts; stock movement and cost layers reconcile; retries do not duplicate sale; cashier cannot override own restricted approval; report drill-through reaches source invoice and movements.

## 2. Special order
**Actors:** counter associate, parts manager, purchasing, receiving, customer.
1. Create demand linked to customer, vehicle/unit, job/deal, required-by date, and promised ETA.
2. Capture deposit or payment authorization according to policy; deposit is a liability until earned/applied.
3. Reserve customer demand, not fictitious physical stock.
4. Add to PO or create supplier request; transmit only after approval and persist provider correlation.
5. Track acknowledgement, supplier ETA changes, partial shipment, backorder, cancellation, and vendor substitution.
6. Receive quantities with barcode/part verification and discrepancy/damage capture.
7. Allocate receipt to the correct demand; avoid general stock availability until allocations are resolved.
8. Notify customer using consent-aware approved channel; log provider acceptance/failure.
9. Fulfill and invoice; apply deposit against eligible amount; release unused deposit through controlled refund.
10. Reconcile PO, receipt, AP, inventory, customer deposit, and final invoice.

**Acceptance:** no over-allocation under concurrency; customer deposit never becomes revenue merely on receipt; cancelled order handles supplier liability and refund separately.

## 3. Purchase order to vendor payment
Draft → approval → sent → acknowledged → partial/full receipt → vendor invoice → match → payment → reconciliation. PO line tracks ordered, acknowledged, shipped, received, damaged, rejected, backordered, cancelled, and invoiced quantities independently. Support over-receipt tolerance, substitute items, freight, duty, landed-cost allocation, vendor credits, core returns, and non-stock expenses. Three-way match policy must be configurable by vendor/category/amount, with explicit exceptions and approval.

## 4. Serialized unit acquisition and sale
**Acquisition:** establish source (PO, trade, consignment, transfer, rental disposition); assign immutable serial identity; verify ownership and source docs; record condition, photos, meter, title/MSO, lien, and recall status; receive at legal entity/location; inspect/PDI; build cost stack with component/source/document; make available only after gates pass.

**Deal:** create worksheet version; appraise trade separately; calculate discount/fees/tax/rebates/payoff; record deposit; submit credit only with lawful purpose and consent; track stipulations and lender decision; produce versioned forms; obtain signatures linked to exact document hash/version; reconcile funding, reserve, fees, commission, and payoff.

**Delivery:** verify identity/title, required disclosures, safety, payment/funding, documents, accessories, customer acknowledgement, and insurance/registration requirements configured for jurisdiction. Delivery changes unit status and posts revenue/COGS only under approved accounting policy. A trade-in is a separate new acquisition with its own serial identity and cost basis.

**Unwind:** freeze normal edits; preserve original deal and posted entries; calculate refunds, lender payoff/funding return, title recovery, product cancellations, commissions/chargebacks, and unit status; post compensating entries.

## 5. Service repair order
1. Schedule or accept walk-in; identify customer and unit by serial/VIN; capture mileage/hours, concern, condition, photos, personal property, and signatures.
2. Check warranty, service contract, recalls/campaigns, prior repairs, open RO, and unit status.
3. Triage safety/diagnostic need; create jobs/operations with labor type, skill, priority, promise date, and payer.
4. Build estimate version with labor, parts, sublet, fees, tax, and authorization ceiling.
5. Obtain approval against exact estimate version, scope, amount, method, actor, and timestamp; any changed work requires new approval.
6. Dispatch by skill/capacity; record clocked time, flat-rate time, technician assignment, and job-level labor.
7. Request/pick/issue parts against job; record substitutions and returns.
8. Separate customer-pay, warranty, internal, policy, and goodwill lines; prevent double-billing and unsupported warranty recovery.
9. Record QC, road test, safety checklist, final meter, technician notes, and unresolved advisories.
10. Notify ready; support pickup/delivery/loaner/rental; invoice and settle.
11. Update unit service history, maintenance reminders, customer timeline, inventory, labor, WIP, receivables, and GL.

**Exceptions:** declined work; estimate expiry; parts unavailable; technician reassignment; warranty denial; supplement; customer unreachable; comeback; sublet delay; safety hold; unit sold/ownership changed during repair.

## 6. Warranty claim and settlement
Coverage and eligibility are evaluated against unit, in-service date, mileage/hours, component, failure code, repair date, and provider rules. Capture pre-authorization, labor operations, parts, evidence, causal notes, diagnostic codes, and customer-pay deductible. Submit a frozen claim version. Partial approval/denial creates line-level variances and dispute paths. Receivable is created only under configured recognition policy. Remittance is matched to claim/line; short-pay, debit memo, and chargeback remain open exceptions until resolved. Never auto-write-off unmatched differences.

## 7. Daily cash and financial close
Cashier closes each drawer with expected vs counted by tender. Processor batches reconcile to invoices, refunds, fees, and settlement dates. Bank deposits reconcile to deposit slips/processor settlements. AP/AR control accounts tie to open items; inventory valuation ties to quantity/cost; customer deposits tie to unapplied balances; warranty/rebate receivables tie to claims; payroll clearing ties to provider register. Exceptions are assigned, aged, escalated, and resolved through approved adjustments. Soft close precedes period lock; locked periods reject ordinary backdated postings.

## 8. E-commerce order fulfillment
Ingest external order idempotently; validate channel/customer/payment/tax; map SKU; reserve eligible stock; flag fraud/provider hold as configured; wave/pick/scan/pack; split shipments; purchase label; confirm carrier acceptance; publish tracking; reconcile channel settlement/fees; handle cancellation/RMA/refund against original order. External events can be delayed, duplicated, or reordered; use event identity, state version, and reconciliation rather than assuming arrival order.

## 9. Rental lifecycle
Quote availability using maintenance/prep buffer; reserve asset; collect deposit and agreement; inspect and record meter/condition/photos; checkout; monitor overdue/extension; return inspection; assess damage/late charges; settle; place asset in cleaning/maintenance hold; return to availability only after clearance. Rental asset cannot be simultaneously reserved for rental and available for sale without explicit transition.

## 10. Cross-cutting exception handling
Every workflow defines: retryable vs permanent errors; owner queue; SLA/age; customer impact; financial/inventory exposure; safe compensation; evidence; notification; escalation; resolution code. No silent data repair, destructive overwrite, or untracked manual bypass.
