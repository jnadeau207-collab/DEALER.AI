# R-14 — Accounting Depth: What a Dealer Controller Expects

Status: research. Supplements R-06 with the items a dealership controller or
dealership-specialist CPA will check before trusting a new system. **Every
item needs CPA sign-off in definition deliverable D-04.**

## 1. Schedules (the controller's daily tool)
Dealership accounting runs on **schedules**: per control account, an open
item list keyed by a control number (stock #, customer #, deal #, vendor #,
claim #) whose total must equal the GL balance. Controllers work schedules
daily (CIT, warranty, receivables, payables, floorplan, used inventory,
customer deposits, F&I payables, employee advances). Requirements: every
line on a control account carries a **control number**; schedules show
aging and memo; zero-balance items auto-clear; schedule == GL at all times
(our Golden Rule makes this structural). Missing control numbers are the
#1 source of reconciliation pain in legacy systems.

## 2. Inventory valuation & LIFO
- Units: specific identification for book. **Tax LIFO** is common for
  new-vehicle inventory in auto (IRS Alternative LIFO Method; separate
  pools for new cars and light trucks). The Alternative LIFO method is **not
  available** to equipment/farm-implement dealers; other dealers may use
  dollar-value LIFO with their own pools. Used vehicles have a separate
  revenue procedure (Rev. Proc. 2001-23) for cars/light trucks.
- **LIFO conformity rule:** if LIFO is used for tax, statements to
  shareholders and creditors must also use LIFO → the system needs a
  LIFO reserve and year-end LIFO adjustment entries, and statements
  presented on LIFO basis.
- Decision needed (DEC-07): support LIFO reserve accounting in v1? Likely
  "year-end adjustment entries with CPA-provided computation" for v1, native
  pool computation later. Must ask design-partner CPAs which methods their
  specialty clients use.

## 3. Revenue recognition specifics
- **F&I products:** the dealer is typically an *agent* (ASC 606) → revenue
  is the net commission (retail − provider cost), which our P-11 already
  does (4300 net + 2400 payable). Some dealers present gross; make it a
  configured presentation with CPA guidance.
- **Chargeback reserve:** variable consideration constrained; reserve
  estimate methodology (historical cancellation rates) must be defined.
- **Service contracts sold by dealer as obligor** (rare; dealer-obligor
  plans) → deferred revenue over contract term. Default: unsupported.
- **Storage pre-bills, prepaid maintenance, gift cards** → deferred
  revenue / breakage policy for gift cards (state unclaimed-property laws).
- **Rebates/incentives:** OEM retail incentives (customer cash) vs. dealer
  incentives (stair-step, volume bonuses) — receivable recognition timing
  and whether they reduce unit cost or are income; holdback.

## 4. OEM financial statements
Many OEMs require a monthly dealer financial statement in the OEM's own
format, submitted electronically (franchise auto: universal; specialty
OEMs: varies). Need: account → OEM line mapping per OEM per version,
non-financial statistics (units sold, RO counts, tech headcount, hours),
validation, submission file generation. Design-partner OEM list drives
which formats (G-F2).

## 5. Multi-entity & groups
Consolidation across entities, intercompany eliminations (due-to/due-from),
management-company fee allocations, shared-service AP, group-level
reporting with drill-down, different fiscal years (rare), entity-level
bank accounts and check stock.

## 6. Taxes beyond sales tax
- Sales/use tax **returns** preparation data per jurisdiction (or export to
  a tax filing service), including trade-in credits and exempt sales
  certificates.
- **Property tax on inventory** (some states assess dealer inventory; some
  have dealer inventory tax prepayment schemes on each unit sold) — check
  launch states.
- Fuel/excise taxes (marine, rare), tire fees, title fees remittance.
- 1099-NEC/MISC; 1099 for floorplan interest is lender-side.
- Payroll taxes via provider.

## 7. AP/AR/banking details controllers expect
Positive pay files for checks, MICR check printing with secure fonts,
dual-signature thresholds, ACH NACHA files with prenotes, vendor 1099
flags, early-pay discounts, recurring entries, accrual reversals on day 1,
statement cycles and finance charges, credit card statement import for
expense reports, bank feed import, cash management dashboard.

## 8. Fixed assets & rental fleet
Asset register, depreciation methods (book SL; tax MACRS/bonus/Section
179 — usually CPA-managed, store tax basis as memo), disposals, rental
fleet transfer to inventory at NBV (P-19), demo unit depreciation policy.

## 9. Payroll scope decision (DEC-08)
Native payroll = tax tables for every state/locality, filings, garnishments,
benefits — a separate company's worth of compliance. Recommendation: v1
integrates with payroll providers; native computes flag-hour pay,
commissions, spiffs, chargebacks and exports gross-pay detail + imports the
payroll journal.

## 10. Close & audit
Period close checklist (R-06 §10), soft-close, closing entries, year-end
close to retained earnings, audit trail exports for external CPAs (GL
detail, schedules, adjusting entries with preparer/approver), document
retention, **reopening rules**. Auditor read-only role with time-boxed
access.

## 11. Reports controllers require on day one (minimum)
Trial balance; departmental P&L (month/YTD, with prior-year compare);
balance sheet; all schedules with aging; cash receipts/disbursements
journals; sales journals by department; F&I product reports; unit
inventory with floorplan detail and aging; parts inventory valuation with
obsolescence buckets; WIP report; tech productivity; warranty
receivable aging; CIT aging; deposit report; sales tax liability by
jurisdiction; 8300 report; daily operating control (DOC — daily snapshot
of sales, gross, units, RO counts against forecast).
