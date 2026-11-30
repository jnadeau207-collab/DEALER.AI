# R-02 — Serialized Unit Inventory (Major Units)

Status: research (descriptive).

## 1. What a "unit" is in specialty retail

A unit is any serialized, titled or registered, individually-costed asset:
motorcycles, ATVs/UTVs, snowmobiles, personal watercraft, boats (HIN),
outboard/inboard engines (engine serial), trailers (VIN), golf carts,
mowers/tractors (serial/PIN), generators, RVs, and some high-value OPE
(zero-turns, compact tractors) that are tracked by serial for warranty.

Key difference from franchise auto: **multi-serial packages**. A single boat
"unit" for sale is commonly a package of:

- Hull (HIN, 12-character ISO 10087 format in the US/EU)
- 1..N engines (outboards; each with its own serial and warranty start)
- Trailer (17-char VIN, titled separately in most states)
- Accessories with serials (trolling motor, electronics, stereo)

Each component has its own title/registration path, warranty registration,
and manufacturer. The deal sells the package; the system must track each
component as a distinct serialized record that can also be sold or swapped
individually (e.g. a re-power: new outboard onto an existing hull).

**Model:** `unit` (serialized record) + `unit_package` (a grouping with a
package price, package state). Package membership is itself versioned
(add/remove component events).

## 2. Unit record (fields)

Identity: serial/VIN/HIN, serial type, check-digit validation result (VIN
mod-11 check digit for 17-char VINs; HIN format check; others vendor-specific),
year, make, model, model code, trim, color(s), body/hull type, class
(new/used/demo/rental/consignment/service-loaner).

Condition & meters: hours, odometer, condition grade, damage notes, photos.

Acquisition: source (OEM order, trade-in, auction, dealer trade, consignment,
customer buy-in, repossession), date, vendor/seller, invoice #.

Costing (specific identification):
- Base invoice cost
- Freight, prep/PDI allowance, dealer-installed options
- Capitalized rigging/reconditioning (from internal ROs)
- Holdback, OEM rebates/incentives (reduce cost or post as receivable — see
  accounting doc)
- **Total capitalized cost** = derived from the unit's cost-layer ledger,
  never a typed-in field.

Floorplan: lender, floorplan line/approval #, funded amount, funded date,
interest-free period end, curtailment schedule, paid-down principal, payoff
date, payoff amount.

Pricing: MSRP, advertised price, internet price, minimum (manager) price,
package price.

Location: store, lot/row/space, yard/rack (marine), in transit, at another
dealer (dealer trade), at customer (demo/loaner).

Title/registration: MSO/MCO (manufacturer's statement/certificate of origin)
in-house flag, title status for used (clean/salvage/rebuilt/bonded), title
in hand, lien holder, registration state.

Warranty: in-service date (set at delivery), OEM warranty registration
submitted/confirmed, extended contracts attached.

Recalls/campaigns: open campaign codes, completed flags (checked before
delivery — selling a unit with an open stop-sale is a hard block).

## 3. Lifecycle (normative state machine lives in doctrine)

Base flow (from `core/LAWS.bend`):

```
OnOrder → InStock ⇄ Rigging
InStock ⇄ Reserved,  Rigging → Reserved
Reserved → Sold → Delivered
```

Real-world states identified in research that the kernel must eventually
model (tracked in `core/KERNEL_REVIEW.md`):

- **In Transit** (shipped from OEM, floorplan clock may already be running).
- **Trade-in entry**: units enter directly at InStock (or `Appraised →
  InStock`), never via OnOrder.
- **Consignment**: dealer doesn't own it; no inventory asset, payable to
  consignor on sale.
- **Rental fleet / Demo / Loaner**: owned, depreciating, not for sale
  (until converted).
- **Storage (customer-owned)**: unit on premises but not inventory.
- **Unwind / return**: Sold → back to inventory (deal cancelled, rescission,
  financing fell through). Must be an explicit reversal event, never a
  state rewrite.
- **Dealer trade out / in**, **Wholesaled** (sold to another dealer/auction),
  **Totaled/Written off**.
- **Stop-sale hold** (open safety recall).

## 4. Rigging, PDI, Internal ROs

Before a new unit is sellable it is assembled ("set-up"), PDI'd (pre-delivery
inspection), and often rigged (boats: controls, gauges, props, batteries;
powersports: winches, plows, windshields; OPE: attachments).

- The work is an **internal RO** whose payer is the unit itself.
- On internal RO close: parts issued and internal labor at cost are
  **capitalized** into the unit (DR 1200 New Unit Inventory). Not expensed.
- OEMs often reimburse a flat PDI/set-up allowance; that's a receivable or
  a reduction of cost, per tenant policy.
- Used units get **recon ROs** — same capitalization, against 1250 Used Unit
  Inventory.
- Post-sale "we-owe" work is *not* capitalized into inventory — it's a cost
  of the deal (DR COGS of the deal / or accrued at deal time).

## 5. Floorplan

Most new units are financed by floorplan lenders (bank floorplans and OEM
captive/third-party commercial finance). Mechanics:

- Unit received on floorplan → DR 1200 / CR 2500 Floorplan Payable
  (sub-account per lender).
- **Interest-free / "free flooring" period**: often 90–360 days depending on
  OEM program; interest accrues after.
- **Curtailments**: scheduled principal paydowns (e.g. 10% at day 180, 10%
  at day 270, balance at day 360). Missed curtailments can trigger
  default / audits.
- **Lender audits**: periodic physical audit of every floored unit; "sold
  out of trust" (SOT) = a sold unit whose floorplan wasn't paid off within
  the contractual window (often 24–72 hours or 5–10 days after sale/funding).
  SOT is a serious default event. DMS must track sold-not-paid-off units
  with a countdown.
- Payoff at sale: DR 2500 / CR cash (or netted from lender funding).
- Monthly interest statements: DR 6xxx Floorplan Interest Expense
  (departmentalized) / CR A/P or cash. Some OEMs pay **floorplan assistance**
  / interest credits → CR to interest expense or cost.

Reporting: floored units by lender, aging buckets (0–30, 31–60, 61–90,
91–120, 120+), next curtailment due, interest accrued, SOT exposure.

## 6. Trade-ins

- **ACV (Actual Cash Value)** = what the trade is worth to the dealer; this
  becomes the used unit's cost basis (DR 1250 at ACV).
- **Trade allowance** = what the customer sees on the buyer's order.
- **Over-allowance** = allowance − ACV; economically a discount on the
  unit sold. Posted as reduction of front gross on the sold unit (not as
  used inventory value). Under-allowance increases front gross.
- **Lien payoff**: if the trade has a lien, dealer owes payoff to the
  lienholder → CR 2050 Trade Payoff Payable; clearing requires check/ACH
  and lien release tracking (title not received until paid).
- Negative equity (payoff > allowance) rolls into the new deal amount
  financed — must be disclosed.
- Appraisal workflow: photos, meter reading, condition grade, recon
  estimate, market comps; appraisal valid for N days.

## 7. Aging & turn

- Aging from acquisition date (or floorplan funding date for floor
  interest).
- Turn, days-to-sell by model/category, aged inventory price-reduction
  ladders (agent-proposed price drops = Tier 2).
- Seasonality: snowmobiles in July and boats in December carry real
  holding cost; OEM "carryover" model-year incentives matter.

## 8. Agent opportunities (units)

| Agent task | Tier |
|---|---|
| VIN/HIN decode + check-digit validation at intake | 1 |
| Photo → condition notes / damage tagging | 1 (draft) |
| Floorplan cliff alerts (units crossing free period / curtailment) | 1 |
| Sold-out-of-trust countdown + payoff draft | 1 alert, 2 payment |
| Aged unit price-drop proposals | 2 |
| Listing copy + syndication feed QA | 1 draft, 2 publish |
| Stop-sale recall check before delivery | kernel hard rule (Tier 3 block on override) |
