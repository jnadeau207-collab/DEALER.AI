# R-05 — Rentals, Seasonal Storage, E-Commerce & Fulfillment

Status: research (descriptive).

## 1. Seasonal storage (critical in northern markets)

Customer-owned units (boats, snowmobiles, PWC, ATVs, motorcycles, mowers)
stored on dealer premises for a season. Dealer is a bailee — not inventory.

**Storage contract:** customer, unit(s), storage type (indoor heated,
indoor cold, outdoor, rack/stack for boats, in-water slip), season
(e.g. Oct 15 – Apr 30) or monthly, rate basis (flat per season, per foot
of length — boats are priced per LOA foot, per month), services bundled
(winterization, shrink-wrap, battery tender, spring commissioning, bottom
paint), insurance requirements (customer's proof of insurance, dealer
liability waiver), signed terms incl. lien/abandonment terms.

**Billing patterns:**
- Pre-bill (deposit due at reservation, balance at intake)
- Installments (monthly over the season)
- Arrears (monthly)
- Revenue recognition: storage revenue earned over the service period →
  pre-billed amounts sit in 2350 Deferred Revenue and recognize monthly.

**Operations:**
- Yard/rack/building map with slot assignments; capacity planning before
  the fall rush; haul-out / launch scheduling (marine).
- Intake inspection: photos, meter reading, condition notes, keys tag,
  personal items log.
- Service add-ons generate ROs against the customer unit (winterize →
  customer-pay RO, often pre-priced menu).
- Spring launch queue: commissioning RO completion gates launch date.
- Delinquency: storage liens per state law; release blocked until paid
  ("unpaid release" is a Tier 3 hard-block for agents, manager override
  only with audit).

## 2. Rentals

Fleet: dealer-owned units in rental class (PWC, pontoons, side-by-sides,
snowmobiles, e-bikes, equipment).

**Reservation lifecycle:** Quote → Reserved (deposit) → Confirmed
(waivers signed, license/ID checked, boater-safety card where required by
state) → Checked Out (meter/fuel out, photos) → Checked In (meter/fuel in,
photos, damage assessment) → Closed (final charges) / Damage Claim →
Settled.

**Pricing:** hourly / half-day / full-day / multi-day / weekly; weekend and
holiday premiums; seasonal rates; required add-ons (fuel, cleaning,
insurance/damage waiver, delivery). Security deposit holds (card
authorization) — authorization ≠ capture; manage expiry.

**Fleet economics:** depreciation per unit (straight-line or usage-based),
utilization %, revenue per unit, maintenance cost per unit (service ROs
internal, expensed to rental dept), out-of-service tracking.

**Rental-to-sale conversion:** at season end, transfer from fixed asset /
rental fleet (with accumulated depreciation) to used unit inventory at net
book value: DR 1250 Used Units (NBV) + DR 1610 Accum. Depreciation /
CR 1600 Rental Fleet (cost). Kernel must model the class transition.

**Compliance:** rental agreements with liability waivers (state
enforceability varies), age requirements, boater education laws, damage
claim documentation.

## 3. E-commerce & marketplace syndication

**Parts webstore:** sync stocked items (qty available = on hand −
allocated − safety buffer), prices (respect MAP), images, fitment
(year/make/model applicability). Orders flow in → reserve stock →
pick/pack/ship or drop-ship → invoice → tracking push-back → returns (RMA).

**Marketplace channels for parts:** general marketplaces (eBay, Amazon,
Walmart), storefront platforms (Shopify, BigCommerce, Magento/Adobe
Commerce, WooCommerce), multichannel listing tools.

**Unit syndication:** inventory feed (photos, price, specs, description,
location, stock #) to vertical classified marketplaces (cycle/boat/ATV/RV
trader-style sites), Facebook Marketplace (via partner feeds), Google
vehicle listings (where eligible), and the dealer's own website.
Feeds: scheduled (hourly/nightly) full or delta, via FTP/SFTP CSV/XML or
API. Each feed is a versioned connector with per-channel field mapping and
validation errors surfaced back to the user.

**Drop-ship:** route an order line directly to a distributor which ships
to the customer; capture distributor order #, tracking, cost; invoice the
customer. GL: no inventory touch — DR 5400 / CR 2000 (or 2100) for the
cost, DR AR or cash / CR 4400 for the sale.

**Marketplace accounting:** marketplace fees and payouts; payouts are net
of fees and refunds → clearing account per channel (1015 Marketplace
Clearing) reconciled per payout report.

**Sales tax:** marketplace facilitator laws mean many marketplaces collect
and remit tax themselves; own-website sales require nexus-based
collection. Tax engine needs channel awareness.

## 4. Shipping

Carrier integrations (UPS, FedEx, USPS via APIs or label brokers, LTL
freight for large items), rate shopping, label print (thermal 4×6),
packing slips, tracking webhooks, oversize/hazmat flags (batteries,
fuel-containing parts, aerosols — carrier hazmat rules), address
validation, signature requirements.

## 5. Agent opportunities

| Agent | Tier |
|---|---|
| Storage contract renewal campaign (consent-gated) | 1 |
| Yard/rack slot optimizer for fall intake | 1 |
| Launch queue sequencing | 1 |
| Rental damage assessment from check-out/in photo diff | 1 draft, 2 to charge |
| Listing quality fixer (missing photos/specs) | 1 draft, 2 publish |
| Marketplace order exception handler | 1 |
| Unpaid release | 3 (blocked) |
