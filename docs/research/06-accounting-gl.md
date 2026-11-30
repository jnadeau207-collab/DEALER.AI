# R-06 — Dealership Accounting & Financial Engine

Status: research (descriptive). The normative chart of accounts and
posting rules derived from this are `docs/doctrine/chart-of-accounts.md`
and `docs/doctrine/posting-rules.md`.

## 1. Why legacy DMS accounting breaks

Operational tables (invoices, ROs, deals, inventory) and GL tables are
maintained by separate code paths and drift. Symptoms: parts inventory
schedule ≠ GL 1300, unit inventory schedule ≠ GL 1200/1250, AR aging ≠
GL 1100, monthly "plug" entries.

**Our approach:** operational state changes and GL postings are produced
by the same command in the same database transaction. The GL entry is a
*derived consequence* of a domain event, built by a deterministic posting
rule, validated by the kernel (balanced, accounts allowed, controlled
accounts only via subledger), and committed atomically with the subledger
movement. There is no other way to write a controlled account.

## 2. Principles

- Double-entry, integer cents, single currency per tenant (USD/CAD
  initially; multi-currency is a later ADR).
- Accrual basis (GAAP). Cash-basis reports are derived views if needed for
  tax.
- Append-only: posted entries are immutable; corrections are reversals
  (`reverse_entry` in `core/LAWS.bend`) or adjusting entries referencing the
  original.
- Every entry carries: tenant, entity (legal entity/EIN), store, accounting
  date, period, source document (type + id + version), command id,
  idempotency key, actor (human or agent + approver), memo.
- Accounting periods: Open → Soft-closed (only adjustments by accountant)
  → Closed (no postings; posting into a closed period is Tier 3). Late
  activity posts to the current open period with a reference.
- **Controlled accounts:** inventory (1200/1250/1300), AR (1100), AP
  (2000), CIT (1120), warranty receivable (1130), floorplan payable (2500),
  customer deposits (2300), sales tax payable (2200). Manual journal
  entries against these are prohibited (kernel Tier 3); only their
  subledger commands may post to them.
- **Departmentalization:** every revenue/COGS/expense line carries a
  department (01 New, 02 Used, 03 F&I, 04 Parts, 05 Service, 06
  Rental/Storage, 09 Admin). Expenses may be allocated across departments
  via allocation rules at period end.
- **Multi-entity:** a tenant may own multiple legal entities (separate
  EINs) and stores. Inter-entity transactions post due-to/due-from pairs
  (1900/2900) that must net to zero in consolidation.

## 3. Subledgers

| Subledger | Control account(s) | Detail key |
|---|---|---|
| Parts inventory | 1300 | item × store (movements) |
| New unit inventory | 1200 | unit (cost layers) |
| Used unit inventory | 1250 | unit (cost layers) |
| Accounts receivable | 1100 | customer × document |
| CIT | 1120 | deal × lender |
| Finance reserve receivable | 1125 | deal × lender |
| Warranty receivable | 1130 | claim |
| Vendor/OEM receivables (rebates, holdback, co-op) | 1140 | program × claim |
| Accounts payable | 2000 | vendor × bill |
| Uninvoiced receipts | 2100 | PO receipt |
| Customer deposits | 2300 | customer × deposit |
| Floorplan payable | 2500 | lender × unit |
| F&I products payable | 2400 | provider × contract |
| Sales tax payable | 2200 | jurisdiction × period |
| Gift cards / store credit | 2320 | card |

Invariant per subledger: Σ open detail == control account balance, at
every transaction boundary. Verified continuously (nightly full check +
per-transaction delta check).

## 4. Cash & banking

- Cash drawers: open (float), tenders (cash, check, card, ACH, gift card,
  store credit, financing), drops, close with blind count, over/short →
  DR/CR 6950 Cash Over/Short.
- Undeposited funds (1010) → bank deposit batch (DR 1000 / CR 1010).
- Card settlements: processor batches settle net of fees → clearing
  account (1012 Card Clearing); fees DR 6xxx.
- Surcharging / dual pricing: card brand rules + state law; disclosures;
  surcharge recorded separately (liability/revenue per tenant policy).
- Bank reconciliation: import statements (OFX/BAI2/CSV or bank feed),
  auto-match, exceptions.
- Petty cash, expense reports, reimbursements.

## 5. AP

Vendor bills (from PO receipts via 3-way match, or direct expense bills),
terms, due dates, early-pay discounts, payment runs (check print with MICR,
ACH NACHA file, virtual card), 1099 tracking (1099-NEC/MISC), vendor
credits and RMAs, recurring bills.

## 6. AR

House charge accounts (fleet/commercial customers), statements, aging,
finance charges (state usury limits), credit limits/holds, payments
applied to specific documents (open-item) — never balance-forward only.
Bad debt write-off: DR 6xxx Bad Debt / CR 1100 (permission-gated).

## 7. Payroll interface

Native payroll is a large regulated surface (tax tables, filings,
garnishments). Recommendation: **T3+ integration with payroll providers**
first (export hours/commissions/flat-rate flags; import journal), native
payroll later only if strategic. Commissions and tech flag-hour pay are
computed natively and accrued (2150 Accrued Payroll).

## 8. Financial statements & dealer reports

- Trial balance, balance sheet, income statement (departmental),
  cash flow.
- **Dealer financial statement** (departmental gross profit, expense
  ratios, absorption rate) — a standard management format in dealerships:
  - **Service absorption** = (parts + service gross profit) ÷ total
    fixed overhead. Target > 100% means fixed ops covers overhead.
  - Gross profit per unit retailed (new/used), F&I per retail unit (PRU),
    parts/service gross %.
- OEM financial statement submission: many OEMs require a monthly
  statement in their own account mapping → we support mapping our COA to
  an external statement format (configurable mapping, not copied
  templates).
- Budgets vs. actuals.

## 9. Taxes

- Sales/use tax: jurisdiction determination (store vs. delivery address;
  titled vehicle tax often based on buyer residence; boats/trailers have
  special rules; trade-in credit varies by state; some states cap tax on
  boats/vehicles). Recommendation: an explicit tax rule engine with
  per-jurisdiction rule sets and effective dates, optionally backed by a
  third-party tax API for parts/e-commerce.
- Tax-exempt customers (resale certificate, agricultural exemption for
  farm equipment — important for OPE/ag dealers, government): certificate
  capture and expiry.
- Payroll taxes via provider.
- Form 8300 (see R-08).

## 10. Period close checklist (automatable)

1. All POS drawers closed and deposited.
2. CIT reviewed; nothing > threshold without note.
3. Warranty receivable aged and reconciled to claim statuses.
4. Floorplan statement reconciled to unit list (every floored unit
   physically or contractually accounted for).
5. Subledger == GL checks green for every control account.
6. Bank recs complete.
7. Accruals: payroll, commissions, floorplan interest, chargeback reserve.
8. Depreciation (fixed assets, rental fleet).
9. Allocations.
10. Soft-close → review → close.

The **Reconciliation & Margin Watchdog** agent performs 1–5 continuously
and reports exceptions.

## 11. Reviewed posting examples (from initial brief) and corrections

The initial brief's posting matrix is sound; review notes:
- *Internal rigging RO close* credited "4550 Internal Labor Recovery".
  Better practice: credit a labor-applied/absorbed account (contra-expense,
  e.g. 6510 Technician Labor Applied) so internal labor does not inflate
  revenue. Kept as tenant-configurable; default to contra-expense.
- *Close warranty RO* credited 2150 Accrued Tech Payroll — correct only for
  the tech-pay portion; the labor sale vs. tech cost are separate legs.
  Doctrine posting rules split these.
- *Financed unit sale* is expanded in doctrine to include over-allowance,
  deposits applied, product payables, and reserve receivable.
