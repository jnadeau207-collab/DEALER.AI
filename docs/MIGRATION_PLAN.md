# Dealer.AI Migration and Cutover Plan

## Principles
Migration is first-class. Preserve source identifiers; never fabricate history. Keep raw extracts immutable and access-controlled. Validate counts and financial/operational totals. No production cutover without dealer sign-off and rollback plan.

## Discovery
Inventory source systems, modules, exports, APIs, file formats, custom fields, entities, locations, users, integrations, attachments, retention duties, and known quality issues. Name data owners and sign-off owners.

## Data domains
Organizations/locations/departments; users/roles; customers/contacts/addresses/consent; suppliers/manufacturers/parts/fitment/supersession/prices; inventory/bins/movements/counts/reservations/open POs/special orders; serialized units/cost/title/documents/trades/status; quotes/orders/invoices/payments/deposits/credits/refunds; deals/forms/funding/commissions; open ROs/estimates/approvals/labor/parts/warranty; rentals; web orders/shipments/RMAs; GL/accounts/opening balances/journals/AP/AR/bank reconciliation; payroll/time as legally and contractually appropriate; documents/images/signatures.

## Pipeline
1. Extract and checksum.
2. Store immutable raw snapshot with source and timestamp.
3. Profile counts, nulls, duplicates, invalid references, date ranges, totals.
4. Map source to canonical model; version transformations.
5. Normalize/stage; preserve source IDs.
6. Resolve duplicates with dealer-approved survivorship.
7. Validate relationships and references.
8. Reconcile stock by part/bin, units by VIN/serial, open POs/ROs/deals, AP/AR aging, deposits, and trial balance.
9. Produce exceptions and obtain sign-off.
10. Load in controlled idempotent batches.
11. Parallel validation and user acceptance.
12. Freeze source, extract final delta, load, verify, cut over.

## Cutover
Named executive, accounting, parts, service, sales, technical owners; frozen configuration/mapping; maintenance window; final checksums/delta counts; reconciled balances/inventory; users/roles/integrations/printers/scanners/payment devices/documents verified; rollback thresholds and decision authority; source retention/export complete.

## Reconciliation report
Source/target counts; accepted/rejected/transformed/duplicate/orphan/unresolved. Financial totals by account/entity, AP/AR aging, deposits, bank/cash, processor clearing, inventory valuation. Operational stock by bin, unit identity/status/location, open POs, special orders, ROs, deals, reservations, shipments.

## Rollback
Maintain source access and snapshots through stabilization. If critical thresholds fail, stop target writes, preserve logs, reconcile target-created transactions, and return to source under documented authority. No ad hoc reverse migration.
