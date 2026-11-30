# R-01 — Parts & Non-Serialized Inventory

Status: research (descriptive). Normative rules derived from this live in
`docs/doctrine/`. Clean-room: built from standard retail/parts-counter practice
and public accounting standards only.

## 1. Why parts is the heartbeat

The parts counter is the highest-frequency workflow in a specialty dealership.
A typical store does hundreds of parts lines a day across three channels:

| Channel | Share of lines (typical) | Latency tolerance |
|---|---|---|
| Walk-in counter (POS) | 30–50% | Customer is standing there. Target < 7 s to create, price, tax, tender. |
| Service (RO parts requests) | 30–50% | Tech is waiting in the bay; idle tech time is lost labor. |
| Phone / web / e-commerce | 5–30% | Minutes, but must reserve stock immediately. |

Design consequence: every lookup must be local-fast (< 100 ms p95), keyboard
driven, and tolerant of partial / fuzzy part numbers (with or without dashes,
leading zeros, vendor prefixes).

## 2. Master Price Book vs. Stocked Inventory

Two distinct datasets that must never be conflated:

| | Price Book (catalog) | Stocked Item (inventory) |
|---|---|---|
| Size | Millions of rows across hundreds of vendors | Thousands to tens of thousands per store |
| Owner | Vendor / distributor (published) | Dealer |
| Mutability | Replaced wholesale by price-file loads, versioned | Changed only through inventory movements |
| Contents | Vendor, part #, description, cost, list/MSRP, MAP, UOM, pack qty, supersession, weight/dims, hazmat flag, UPC, category | Qty on hand per location/bin, avg/FIFO cost, min/max, bins, last sold/received, velocity class |

Rules:
- A part can be sold or special-ordered straight from the price book without
  anyone manually creating an item. The first stocking receipt *materializes* a
  stocked item linked to the price-book row (vendor + normalized part #).
- Price-book rows are effective-dated. A sale captures the price-book version
  used, so later disputes can be reproduced.
- Price-book loads are imports, not edits: staged → validated → diffed →
  activated. A failed load never corrupts the active book.
- Stock items carry their own cost (what the dealer actually paid); the price
  book carries current replacement cost. Margin reporting must distinguish
  "margin on actual cost" vs. "margin on replacement cost".

### Part-number normalization
- Canonical key: `(vendor_id, normalized_part_number)`.
- Normalization: uppercase, strip whitespace, `-`, `.`, `/`; keep the original
  display form. Vendor-specific rules (e.g. leading-zero padding) are
  plug-in normalizers, versioned.
- UPC/EAN/GTIN are secondary keys (many-to-one; a UPC can map to different
  pack sizes).

## 3. Supersessions & Cross-References

- A supersession is a directed edge `old → new` with type:
  `replaced_by` (1:1), `replaced_by_kit` (1:N with quantities),
  `consolidated_into` (N:1), `nla` (no longer available, terminal, no successor).
- Chains can be 4+ hops. Resolution walks the graph to the current terminal,
  detecting cycles (vendor data errors do contain cycles; surface them,
  never loop).
- Resolution is applied at: lookup (show "superseded by X, 3 on hand"),
  ordering (never order a dead number), receiving (vendor ships the new
  number against a PO line for the old one), and return processing.
- Stock on hand under an old number is *not* auto-renamed. Offer a
  merge-transfer movement (old item → new item at cost) which is itself an
  auditable inventory movement.
- Interchange / cross-reference (OEM ↔ aftermarket equivalents) is a separate,
  undirected, confidence-scored relation. Never auto-substitute; suggest.

## 4. Pricing

Price fields per item/price-book row: Cost, List/MSRP, MAP (minimum advertised),
Dealer price, Jobber/Wholesale.

**Pricing matrix (cost-plus escalator).** Markup tiers by cost band, e.g.:

| Cost band | Markup on cost |
|---|---|
| $0.00 – $2.00 | 200% |
| $2.01 – $10.00 | 100% |
| $10.01 – $50.00 | 60% |
| $50.01 – $200.00 | 40% |
| > $200.00 | 25% |

Matrices are configurable per tenant, per vendor, per category, and per
price level, with an explicit precedence order. Each matrix may be "cost-plus"
or "list-minus" and may cap at list price.

**Customer price levels:** Retail, Employee, Wholesale/Dealer, Fleet,
Warranty (OEM reimbursement rate — often list or cost + X%), Internal
(cost, for rigging/PDI and shop use).

**Price resolution order (proposed default):**
1. Manual override on the line (permission-gated; reason code required;
   below-cost overrides are a Tier 2 action for agents).
2. Contract / customer-specific price.
3. Promotion (date-bounded).
4. Customer price level → matrix.
5. List price.

MAP: advertised price on webstores/feeds must not be below MAP; counter sale
may be. Flag, don't block, at counter.

Rounding: configurable "price endings" (e.g. .99/.49) applied after matrix.
All money is integer cents; rounding rules are explicit and tested.

## 5. Locations, Bins, Counts

- Hierarchy: Tenant → Store (location) → Warehouse/zone → Bin.
- An item has a primary bin and 0..N overflow bins per store. Qty is tracked
  per (item, store, bin) — or per (item, store) with bin as advisory; tenant
  choice, locked after go-live. Default: per (item, store) quantities with
  bin assignments, to keep counter speed; per-bin quantities as an upgrade
  for multi-warehouse operations.
- **Cycle counts:** generate count sheets by bin range, vendor, ABC velocity
  class, or "items with negative or suspicious on-hand". Count tasks freeze a
  snapshot qty per line; variance = counted − snapshot − movements since
  snapshot (so the store can keep selling during a count).
- **Full physical inventory:** freeze, count (multi-counter with blind
  recount on variance threshold), review, post. Posting creates one
  adjustment movement per variant line and a single balanced GL entry
  (DR/CR 1300 vs. 5480 Inventory Adjustment / Shrink).
- Negative on-hand: allowed only by tenant policy (common in practice when
  receiving lags selling). If allowed, cost of the oversold units is resolved
  at receipt ("cost true-up" movement). Default: allow with warning; flag in
  nightly watchdog.

## 6. Inventory Movements (the subledger)

Every quantity change is an append-only movement:

| Movement type | Qty | Cost effect | GL pairing |
|---|---|---|---|
| `receipt_po` | + | at PO/invoice cost | DR 1300 / CR 2100 |
| `receipt_return_customer` | + | at original sale cost | DR 1300 / CR 5400 |
| `sale_pos` | − | at current cost (WAC/FIFO) | DR 5400 / CR 1300 |
| `issue_ro_customer` | − | current cost | DR 5410 COGS Parts-Service / CR 1300 |
| `issue_ro_warranty` | − | current cost | DR 5500 / CR 1300 |
| `issue_ro_internal` | − | current cost | DR 1200 (capitalize to unit) or DR 6xxx shop expense / CR 1300 |
| `return_to_vendor` | − | original cost | DR 2000 or 1140 Vendor Credits Receivable / CR 1300 |
| `transfer_out` / `transfer_in` | −/+ | same cost, paired | Inter-store: DR 1300(B) / CR 1300(A) (+ due-to/due-from if separate entities) |
| `adjustment_count` | ± | current cost | DR/CR 5480 |
| `cost_revaluation` | 0 | value only | DR/CR 1300 vs 5490 |
| `supersession_merge` | −/+ | same cost | none (net zero) |

Invariant (Golden Rule): Σ(extended value of all movements, per store) ==
GL 1300 balance for that store, at every committed transaction boundary.

## 7. Costing

- Tenant chooses **Weighted Average Cost** (default; industry-typical) or
  **FIFO** per tenant, locked after the first posting.
- WAC recomputed on each receipt: `new_avg = (qoh*avg + rcv_qty*rcv_cost) / (qoh + rcv_qty)`,
  computed in integer micro-cents, rounding residuals pushed to a rounding
  account so the subledger and GL never drift by a penny.
- When qoh ≤ 0 at receipt, WAC resets to receipt cost; any oversold cost
  difference posts to variance.
- Landed cost: freight-in can be allocated into item cost (by value, by
  weight, by qty) or expensed to 5490 — tenant policy.
- Vendor invoice cost ≠ receipt cost → price variance: either revalue
  remaining on-hand (if still on hand) or post to 5490.

## 8. Purchasing

- **PO lifecycle:** Draft → Submitted → Acknowledged → Partially Received →
  Received → Invoiced → Closed (plus Cancelled). Lines carry ordered,
  backordered, received, invoiced, cancelled quantities.
- **PO Pad / suggested order:** a staging area where demand lands
  automatically — special orders, below-min items, RO requests — grouped by
  vendor, then converted into POs on the vendor's order day / free-freight
  threshold.
- **Stock orders vs. emergency orders:** vendors price differently (stock
  order discount, emergency surcharge). Model order type on the PO.
- **Receiving:** scan-driven; match by part #, supersession, or UPC; handle
  over/short/damaged/wrong-part; auto-print bin & SO labels; trigger SO
  customer notifications immediately.
- **Three-way match:** PO ↔ receipt ↔ vendor invoice. Uninvoiced receipts sit
  in 2100 (accrued); posting the vendor invoice moves them to 2000 A/P.

## 9. Special Orders & Deposits

Special order (SO) = a demand line for a part not on hand, tied to a customer
and optionally an RO or deal.

Lifecycle: Requested → (Deposit Collected) → On PO → Ordered → Received →
Customer Notified → Picked Up/Installed → Closed; side exits: Cancelled
(restock-fee policy), Abandoned (aging > N days after notify → move to stock or
return to vendor).

- Deposits post DR 1010 / CR 2300 Customer Deposits (liability) and are
  applied at invoice. Unapplied deposits are a reconciliation report.
- On receipt, the received quantity is **allocated** (reserved) to the SO so
  counter staff can't sell it to a walk-in.
- Notification is consent-gated (TCPA ledger) — SMS only with active consent,
  else email/phone task.
- Agents: "parts chaser" monitors SOs aging on PO without vendor ack/ship
  confirmation; drafts vendor inquiry and customer update (Tier 1).

## 10. Cores, Fees, Kits

- **Core charge:** a refundable deposit line on the sale (battery, starter,
  caliper). Customer returns the core → credit. Dealer returns cores to the
  vendor → vendor credit. Track: core owed by customer, core in house, core
  returned to vendor, core credit received. GL: 2310 Core Deposits Payable
  (customer side), 1145 Core Receivable (vendor side).
- **Environmental / disposal fees:** battery, tire, oil, hazmat. Often
  state-mandated, sometimes taxable, sometimes remitted to the state (→
  liability account per fee type). Configurable fee rules by jurisdiction.
- **Kits / assemblies:** a kit SKU that explodes into components at sale
  (inventory relief per component) or a pre-built assembly (assembly
  movement consumes components and produces the parent item).

## 11. Replenishment

- Min/Max with **seasonal profiles** (snow season, boating season, mowing
  season) — per item or per category, with calendar windows.
- Reorder point = demand during lead time + safety stock; lead time per
  vendor (and per vendor warehouse).
- **Lost sales:** a counter action "customer asked, we didn't have it, they
  left" — recorded as demand even without a sale; feeds stocking decisions.
- Velocity / ABC classification recomputed nightly.
- Obsolescence: items with no movement > N months, list for return-to-vendor
  programs (many distributors offer annual stock-return allowances).

## 12. Agent opportunities (parts)

| Agent task | Tier | Notes |
|---|---|---|
| Packing slip / invoice OCR → staged receipt | 1 draft, 2 commit | Matches lines to PO, flags variance/supersession/backorder. |
| Parts chaser (overdue SO / PO) | 1 | Drafts vendor + customer messages; sends customer message only with consent. |
| Suggested stock order | 1 draft, 2 submit | PO submission to vendor is Tier 2. |
| Price-file anomaly detection | 1 | Flags > X% cost change, cycles in supersessions. |
| Cycle count planner | 1 | Picks bins with highest error probability. |
| Below-cost / below-MAP sale | 2 | Agent may propose; human approves. |
