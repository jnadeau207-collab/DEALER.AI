# R-10 — Data Migration & Cutover

Status: research (descriptive). Migration is a product feature (AGENTS
rule 7), not services glue.

## 1. Sources

Legacy systems export via: CSV/Excel report exports, database dumps
(when the dealer has rights), vendor-provided export files, or API. Our
**importer framework** accepts any of these through a staging schema;
source-specific *mappers* are written from the dealer's own exported
data and public file formats — never from a competitor's internal
schema documentation (clean-room).

## 2. What migrates live (active state)

| Domain | Fields | Validation |
|---|---|---|
| Customers / vendors | names, addresses, phones, emails, tax-exempt certs, house account terms | dedupe (fuzzy name + phone/email), address normalization; **consent is NOT migrated as granted** unless source has auditable evidence → else imported as "unknown" |
| Parts on hand | vendor, part #, bin(s), QOH, average cost, list, min/max | Σ(QOH × cost) == opening GL 1300 per store |
| Units on hand | serial/VIN/HIN, class, acquisition date, capitalized cost, floorplan lender/balance/dates | Σ cost == opening 1200/1250; floor balances == lender statement |
| Open ROs | header, jobs, labor/parts posted so far, authorizations | WIP value == opening WIP account |
| Open special orders + deposits | customer, part, qty, deposit | Σ deposits == opening 2300 |
| Open POs | vendor, lines, received qty | uninvoiced receipts == opening 2100 |
| Open AR | per customer per document | aging total == opening 1100 |
| Open AP | per vendor per bill | == opening 2000 |
| CIT, warranty receivables | per deal/claim | == opening 1120 / 1130 |
| Opening trial balance | every GL account | balanced; ties to all subledgers |
| Storage contracts, rental reservations | active season | deferred revenue ties |
| Gift cards / store credit | balances | == 2320 |

Opening balances post as **one opening journal per entity** dated
cutover date − 1, flagged `source=migration`, plus subledger opening
movements that reference it. After that, normal rules apply.

## 3. Read-only archive

History (closed ROs, invoices, deals, unit history, parts sales history
for demand) goes into an **archive store** (JSON documents, searchable,
tenant-isolated, immutable) — never into the live GL. Unit service
history must be visible on the unit timeline ("what was done to this
serial before?"). Parts demand history feeds min/max on day 1.

## 4. Cutover runbook

1. **T-30 days:** mapping workshop; trial extraction; first import into a
   sandbox tenant; reconciliation report; configure COA mapping, tax
   rules, price matrices, users/roles, hardware.
2. **T-14:** second trial import with fresh data; staff training in
   sandbox with their own (migrated) data.
3. **T-7:** freeze configuration; integration credentials staged.
4. **Friday close:** legacy system to read-only after last transaction;
   final extraction.
5. **Saturday:** automated import + reconciliation suite. Gate: every
   subledger == opening TB to $0.00; counts of open documents match;
   sample spot checks (50 random parts, all units, all open ROs).
6. **Sunday:** dry-run scripted transactions (counter sale, RO open/close,
   deal, PO receive) in production tenant, then reverse them via proper
   reversals (or run in a cloned tenant).
7. **Monday:** go live; migration concierge on site/remote; daily
   reconciliation for 30 days.

Rollback criterion defined in advance: if reconciliation cannot reach
$0.00 by Sunday noon, stay on legacy one more week.

## 5. Tooling to build

- Staging schema + mapper SDK (TypeScript), per-domain validators.
- Reconciliation engine reused from the production watchdog.
- Dedupe UI for customers/vendors.
- Idempotent re-runnable imports (import batch id; re-import replaces
  staging, never production).
- **Export is symmetrical:** a tenant can export all of its data in
  documented open formats at any time (portability rule).
