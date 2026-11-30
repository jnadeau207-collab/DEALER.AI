# R-04 — Sales, Desking & F&I

Status: research (descriptive).

## 1. Lead → Deal pipeline

Lead sources: walk-in, phone, web form, marketplace listing inquiry, OEM
lead program, chat/SMS, referral, event/boat show, service-to-sales
(equity/upgrade opportunities from service customers).

Lead lifecycle: New → Contacted → Appointment → Showroom/Demo → Working
(desked) → Sold / Lost (reason) / Dormant (nurture). Speed-to-lead is the
#1 conversion driver; first response within minutes.

Consent: lead form must capture TCPA-grade consent text if SMS/automated
calls will follow (see R-08). Agents cannot text a lead without active
consent in the ledger.

## 2. The deal jacket (one quote → one deal)

A deal contains:
- Buyer, co-buyer (each with ID verification, OFAC result, credit app)
- Units sold (1..N serialized units / packages) with selling price
- Accessories/parts (P&A) added to the deal (stock or special order)
- Rigging / install labor (internal RO linked to deal)
- Trade-ins (0..N) with ACV, allowance, payoff, lienholder
- Rebates (OEM customer cash — dealer receivable from OEM), dealer discounts
- Fees: doc fee (state-capped in some states), freight/destination, prep/
  setup, title, registration, plate, lien recording, tire/battery fees
- Taxes: state/county/city/special district; trade-in credit rules vary by
  state; some states tax doc fees, F&I products, or not; marine/boat
  taxes may have caps; out-of-state delivery rules
- F&I products
- Financing: cash / outside lender / dealer-arranged retail installment
  contract (RISC) / lease (rare in specialty)
- Down payment, deposits applied
- We-owe / due bill items

Deal states: Quote → Desking (worksheet versions) → Pending credit →
Approved (stipulations) → Contracted (signed) → Delivered → Funded →
Posted/Closed. Exits: Lost, Unwound (post-contract cancellation; explicit
reversal), Rehash (re-contract with a different lender/terms → new
contract version; old one voided with lender).

**Worksheet versions** are immutable snapshots; the customer-facing quote
references a version. Payment calculations (APR, term, amount financed,
finance charge) must follow Truth in Lending (Reg Z) disclosure math;
amount-financed and APR tolerance rules apply. Daily simple interest vs.
precomputed — almost all specialty retail contracts are simple interest.

## 3. Credit

- Credit application (individual / joint), stored as highly sensitive PII
  (encrypted fields; access logged).
- Soft-pull prequalification and hard pulls via a credit/compliance
  aggregator; adverse action / risk-based pricing notices are lender- or
  dealer-obligation depending on structure — the system must generate
  notices where the dealer is responsible.
- Submission to lenders through lender portals/aggregators; decisions
  return with stipulations (proof of income, residence, insurance) tracked
  as a checklist.
- Lender programs: buy rate, max advance (LTV) on unit + products,
  max term by unit age/amount, dealer participation (markup over buy rate,
  capped), flat fees.

## 4. F&I products

Product types: Extended Service Contract (ESC/VSC), GAP, Tire & Wheel,
Prepaid Maintenance, Theft/GPS/etching, Appearance/Paint & Fabric,
Marine-specific (hull/engine ESC, towing), Credit Life/Disability (state
regulated), Roadside.

For each sold product: provider, plan/term/coverage, retail price, dealer
cost, provider remittance due, dealer gross, contract #, registration status.

- **Menu selling:** present good/better/best packages with payment impact;
  every presented menu is stored (product, price, payment shown, customer
  decline signatures) for compliance (consistent presentation, no
  discriminatory product pricing).
- **Product remittance:** dealer collects retail, owes provider cost →
  CR 2400 F&I Products Payable; difference is F&I income (4300).
- **Finance reserve / participation:** lender pays dealer for rate markup
  or flat → 1125 Finance Reserve Receivable / CR 4310.
- **Chargebacks:** if the customer cancels a product or pays off early
  (often within 90–180 days), provider/lender charges back the dealer's
  income. Accrue a chargeback reserve (estimated liability), track actual
  chargebacks per deal, and claw back F&I commission per pay plan.
- Cancellations: pro-rata refund computation per provider rules.

## 5. Contracts in Transit (CIT) & funding

When a financed deal is signed and delivered, the lender has not yet paid.
- At delivery: DR 1120 Contracts in Transit (lender sub-ledger) for the
  amount financed (net of any lender fees) / balance as deal posting.
- When funded: DR cash / CR 1120. Variance (lender fees, short funding) →
  explicit adjusting entry with reason.
- **CIT aging > 7–10 days is a red flag** (missing stips, contract errors,
  lender rejected). Watchdog surfaces daily with blocking reasons.
- Floorplan payoff often triggers on funding — sold-out-of-trust clock.

## 6. Documents

Generated documents per deal (jurisdiction-specific templates, owned by us,
not copied):
- Buyer's order / purchase agreement
- Retail installment sales contract (usually lender- or
  form-vendor-provided; we map fields, not author the legal form)
- Bill of sale
- Odometer disclosure (federal requirement for titled motor vehicles within
  the applicable exemption rules; many off-road units are exempt) and
  hour-meter disclosures
- Title application / registration forms (state DMV; boat registration via
  state wildlife/boating agencies; USCG documentation for some vessels)
- Privacy notice (GLBA)
- Risk-based pricing / adverse action notices
- We-owe / due bill
- Form 8300 customer notice (if applicable)
- As-is / warranty disclaimers (used units — e.g. the FTC Used Car Rule
  Buyers Guide applies to used *cars/light trucks*, not most powersports;
  state rules vary)
- Product contracts (F&I)

Documents are rendered from a versioned template set, stored as immutable
PDFs with a hash, linked to the deal version they represent. E-signature
with audit trail (ESIGN/UETA-compliant consent and record retention).

## 7. Deal posting (summary)

On "post deal" (delivered + contracted), one balanced journal entry
(see doctrine posting rules) recognizes: unit sales and COGS (specific ID
cost), P&A sales/COGS, F&I income, trade-in into used inventory at ACV,
over/under-allowance, payoff payable, taxes/fees payable, deposits
applied, down payment received, CIT or cash, rebates receivable, product
payables, finance reserve receivable, and floorplan payoff liability
movement (payoff itself may be separate).

Deal gross views: front gross (unit), back gross (F&I), P&A gross, total;
commissionable gross per pay plan (packs/fees deducted).

## 8. Commissions & pay plans

Salesperson: % of front gross, flat per unit, mini-deal minimums, splits
between salespeople, spiffs (OEM and dealer), F&I manager % of back gross,
chargeback clawbacks. Commission computed from posted deal data →
payroll accrual.

## 9. Agent opportunities (sales/F&I)

| Agent | Tier |
|---|---|
| Speed-to-lead responder (consent-checked) | 1 |
| Appointment setter | 1 |
| Deal desking assistant (payment scenarios, lender program fit) | 1 (draft worksheets) |
| Stip collector (requests docs from customer, checks completeness) | 1 |
| Submit credit app to lender | 2 |
| CIT watchdog | 1 |
| Menu presentation copilot | 1 (cannot alter prices/rates without human) |
| Unwind / rehash | 2 (human executes) |
| Rate markup above cap / pricing exception | 3 (blocked) |
