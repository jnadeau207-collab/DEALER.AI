# D-POST — Posting Rules

Status: **normative**. Each operational event maps to exactly one
deterministic posting rule. A rule is a pure function
`(event, tenant_config) → JournalEntry` implemented in the kernel; the
shell persists the result atomically with the subledger change.

Notation: amounts in integer cents. `X` = extended amount. Every entry must
satisfy kernel Law 1 (balanced) plus the strengthened checks in
`core/KERNEL_REVIEW.md` (non-empty, no zero lines, ≥ 1 debit and ≥ 1 credit).

## P-01 Receive parts on PO (no vendor invoice yet)
| DR | CR |
|---|---|
| 1300 Parts Inventory (received qty × PO cost) | 2100 Uninvoiced Receipts |

## P-02 Post vendor invoice against receipts
| DR | CR |
|---|---|
| 2100 Uninvoiced Receipts (receipt value) | 2000 AP (invoice total) |
| 5490 Variance (invoice − receipt, if item no longer on hand) **or** 1300 revaluation (if on hand) | |
| 5490/1300 Freight-in (per landed-cost policy) | |
Negative variance flips sides.

## P-03 Counter sale (cash/card), stock item
| DR | CR |
|---|---|
| 1010 Undeposited (cash/check) or 1012 Card Clearing | 4400 Sales — Parts (dept 04) |
| 5400 COGS — Parts (cost) | 2200 Sales Tax Payable |
| | 1300 Parts Inventory (cost) |
House charge: DR 1100 instead of cash.

## P-04 Customer deposit (special order or deal)
| DR | CR |
|---|---|
| 1010 / 1012 | 2300 Customer Deposits |
Applied at invoice: DR 2300 / CR 1100 or applied in the sale entry in
place of tender.

## P-05 Customer return (restock)
Reverse of P-03 at original sale price & original cost (links to the
original invoice line); restocking fee CR 4400.

## P-06 Receive floorplanned unit
| DR | CR |
|---|---|
| 1200 New Unit Inventory (invoice cost) | 2500 Floorplan Payable (lender, funded amount) |
| | 2000 AP — OEM (any non-floored portion, e.g. freight) |

## P-07 Capitalize internal RO to unit (rigging/PDI/recon)
| DR | CR |
|---|---|
| 1200 (new) or 1250 (used) — parts cost + labor at cost + sublet cost | 1300 Parts Inventory (parts cost) |
| | 6510 Technician Labor Applied (labor at tech cost; contra-expense) |
| | 2000/2100 Sublet vendor |
Tenant option: credit 4550-style internal labor revenue instead of 6510 —
off by default (inflates revenue).

## P-08 Customer-pay RO invoice
| DR | CR |
|---|---|
| 1010/1012/1100 (total incl. tax) | 4500 Labor Sales (05) |
| 5500 COGS Labor (flag hours × tech cost rate) | 4410 Parts Sales (04 or 05 per tenant) |
| 5410 COGS Parts | 4540 Sublet Sales; 4560 Shop Supplies |
| 5450 COGS Sublet | 2200 Sales Tax; 2220 Env. fees |
| | 1300 Parts Inventory; 1350 WIP (sublet/labor accrued during RO) |
| | 2150 Accrued Payroll (flag-hour pay, if accrued at close) |
Note: tech cost may be recognized via 1350 WIP during the RO (job clock)
and relieved at close; choice is a tenant policy fixed at setup.

## P-09 Warranty RO close (claim created)
| DR | CR |
|---|---|
| 1130 Warranty Receivable (claim amount) | 4520 Warranty Labor Sales |
| 5520 COGS Warranty Labor | 4420 Warranty Parts Sales |
| 5420 COGS Warranty Parts | 1300 Parts Inventory |
| | 2150 Accrued Payroll / 1350 WIP |

## P-10 Warranty claim paid / short-paid
| DR | CR |
|---|---|
| 1000 / 1140 OEM open account (paid amount) | 1130 Warranty Receivable (full claim) |
| 6360 Warranty Write-off (short-pay) | |
Tenant option: short-pay as contra-revenue (4520) instead of 6360.

## P-11 Unit sale — financed, with trade, F&I (deal posting)
Let: P = unit price, C = unit cost (specific ID), A = trade allowance,
V = trade ACV, L = trade lien payoff, F = amount financed (to CIT),
D = down payment received at signing, Dep = prior deposits applied,
T = taxes, G = govt/title fees, Fee = doc fee, Prod = F&I product retail,
ProdCost = product cost, R = finance reserve, PA = P&A price, PAC = P&A cost.

| DR | CR |
|---|---|
| 1120 CIT — lender (F) | 4100 Sales — New Units (P) |
| 1010 Down payment (D) | 4400 P&A Sales (PA) |
| 2300 Deposits applied (Dep) | 4800 Doc Fee (Fee) |
| 1250 Used Unit Inv — trade (V) | 4300 F&I Product Income (Prod − ProdCost) |
| 4160 Over-allowance (A − V, if A > V) | 2400 F&I Products Payable (ProdCost) |
| 5100 COGS — New Units (C) | 2200 Sales Tax (T) |
| 5400 COGS — P&A (PAC) | 2210 Title/Reg fees (G) |
| 1125 Finance Reserve Receivable (R) | 2050 Trade Lien Payoff (L) |
| | 4160 Under-allowance (V − A, if V > A) |
| | 1200 New Unit Inv (C) |
| | 1300 Parts Inv (PAC) |
| | 4310 Finance Reserve Income (R) |
Balance identity: F + D + Dep + A = P + PA + Fee + Prod + T + G + L
(i.e. trade allowance counts as consideration). The kernel checks
balance; the deal engine checks the identity before producing the entry.
Cash deal: replace 1120 with tender accounts. Floorplan payoff is a
separate event (P-13), triggered at sale or funding per lender terms.

## P-12 CIT funded
| DR | CR |
|---|---|
| 1000 Checking (funded amount) | 1120 CIT (F) |
| 6450 / 4310 adjustments (lender fees / reserve differences) | 1125 (if reserve paid in same funding) |

## P-13 Floorplan payoff
| DR | CR |
|---|---|
| 2500 Floorplan Payable (unit balance) | 1000 Checking |
Interest statement: DR 6400 (dept 01/02) / CR 2000 or 1000.
Curtailment: same as payoff for the curtailed principal amount.

## P-14 Trade lien payoff paid
| DR | CR |
|---|---|
| 2050 Trade Lien Payoff Payable | 1000 Checking |

## P-15 F&I chargeback
| DR | CR |
|---|---|
| 4320 F&I Chargebacks (contra) | 2000 AP — provider/lender, or 1125 |
Commission clawback through payroll (2150).

## P-16 Physical count / cycle count variance
| DR | CR |
|---|---|
| 5480 Shrink (loss) | 1300 Parts Inventory |
(or reverse for overage)

## P-17 Inter-store transfer (same entity)
DR 1300 [store B] / CR 1300 [store A] at cost. Different entities: add
1900/2900 due-from/due-to legs and treat as a sale/purchase at cost.

## P-18 Storage contract billing (pre-bill)
DR 1100/1010 / CR 2350 Deferred Revenue; monthly recognition DR 2350 / CR
4650 (dept 06).

## P-19 Rental-to-sale conversion
DR 1250 (NBV) + DR 1610 (accumulated depreciation) / CR 1600 (cost).

## P-20 Cash drawer close
DR/CR 6950 Over/Short vs. 1010 for counted − expected.

## P-21 Opening balances (migration only)
One entry per entity with all opening balances; any imbalance posts to
3999 and blocks cutover until 3999 = 0 after review.

## P-22 Reversal (any entry)
`reverse_entry(original, new_key)` — same accounts, sides flipped,
referencing the original entry id, dated in the current open period.
Reversals of reversals are allowed (re-instatement) but must reference
the chain.

## Global posting constraints

1. Entry date within an open period (closed period = Tier 3).
2. Every line references an existing, active account of the entry's
   entity; control-account lines require the posting command to be the
   registered subledger owner.
3. Department required on 4xxx–6xxx lines.
4. Idempotency: `(tenant_id, idempotency_key)` unique across journal
   entries; replaying the same command returns the original entry.
5. Source linkage: every entry references the command and the domain
   document version that produced it.
