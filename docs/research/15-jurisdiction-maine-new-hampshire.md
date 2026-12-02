# R-15 — Jurisdiction Pack: Maine & New Hampshire

Status: research. **Every item needs verification by counsel/CPA and current
agency publications before it is encoded (D-04, D-05, D-09).** Items marked
**[V]** were confirmed in an official source during research; **[K]** is
background knowledge to verify.

## 1. Why this pack is the core of v1
The launch tenant sells across a state with a general sales tax (ME) and a
state without one (NH), from stores on both sides, to buyers from both
states and beyond. The tax and registration outcome depends on: store
state, buyer residence, delivery or pickup location, unit type, buyer type
(retail / farm / commercial / dealer-resale / government / tribal), and
trade-in. These are first-class inputs to the tax engine.

## 2. Sales & use tax

| Topic | Maine | New Hampshire |
|---|---|---|
| General sales tax | Yes; general rate 5.5% **[K — verify current rate]** | No general sales tax **[K]**; trailer listings advertise "no sales tax at time of sale" for NH pickup **[V]** |
| Vehicle sales by dealers | Dealer collects on in-state sales unless an exemption applies; Instructional Bulletin 24 (vehicle dealers, Dec 2025 revision) governs **[V]** | n/a for sales tax; title/registration fees apply **[K]** |
| Nonresident / immediate removal | Exempt when the vehicle (incl. ATVs and snowmobiles) is removed from Maine immediately on delivery; buyer signs an affidavit (form ST-A-106, Dec 2025 version with nonresident checkbox) **[V]** | — |
| Use tax at registration | Vehicles registered in Maine are subject to use tax paid before registration, including vehicles bought out of state (e.g. a Maine resident buying in NH) **[V]** | — |
| Trade-in credit | Rules apply to specific vehicle types **[K — verify which types (incl. ATVs, snowmobiles, boats, trailers?)]** | — |
| Farm / commercial exemptions | Exemption card from Maine Revenue Services (valid up to 4 years) for depreciable machinery & equipment and repair parts used directly and primarily in qualifying commercial activity (farming, fishing, wood harvesting, etc.); seller keeps an affidavit plus a copy of the card for each sale (ST-A-126 / IB 59) **[V]** | — |
| Resale (dealer-to-dealer docks wholesale) | Resale certificate **[K]** | — |
| Tribal member sales | Dealer-tribal member form exists (STA129) **[V]** | — |
| Watercraft | Watercraft-specific exemption document exists (STA113) **[V — read for rules]** | — |

Engine requirements:
- Tax determination function: (store_state, delivery_state, buyer_residence, buyer_type, item_class, certificate on file?) → (tax jurisdiction, rate, taxable base after trade credit, required affidavit/certificate forms).
- **Certificate vault**: exemption cards with expiry; an affidavit per sale is generated and stored in the deal/invoice jacket.
- Audit trail: every non-taxed sale has an exemption reason and evidence.

## 3. Registration & titling (by unit class)

| Unit class | Maine | New Hampshire |
|---|---|---|
| Cars/trucks/motorcycles/RVs (motorized) | Bureau of Motor Vehicles title; registration usually begins at the **municipality** (town office), with **municipal excise tax** paid at registration **[K]** | Registration begins at the **town/city clerk** (municipal permit fee), then the state portion; title for model years under a cutoff **[K]** |
| Towable RVs & trailers | Title required above a weight threshold; registration via town/BMV **[K — verify threshold]** | Title/registration rules by weight **[K]** |
| ATVs & snowmobiles | Inland Fisheries & Wildlife (IF&W): new registrations through a registration agent or IF&W Augusta; ATV first registration for residents through the local town; **sales/use tax proof required on first registration** **[V]**. Dealer registration & license ($15/yr, due July 1); **dealers can issue temporary registrations ($1 each)** **[V]**. No excise tax on ATVs/snowmobiles **[V]** | OHRV & snowmobile registration through Fish & Game and agents **[K — verify dealer agent program]** |
| Watercraft & boats | IF&W registration; **watercraft excise tax** applies **[V/K]** | NH boat registration via DMV/agents **[K]** |
| Tractors / heavy equipment | Farm tractors and special mobile equipment have distinct registration treatment **[V partial]**; most off-road equipment is not titled **[K]** | **[K — verify]** |
| Containers | Not titled; bill of sale **[K]** | same |

Product consequences:
- **Registration path is a property of (unit class × state).** The deal engine must produce the right forms, fee lines, temp-registration issuance (ME IF&W dealer temps), and post-sale task list (submit to agent/town/state).
- **Municipal excise tax / permit fees** are collected by the town, often by the customer after the sale. The system must show estimates as disclosure only (not dealer revenue), unless the dealer collects as agent.
- **Temporary registration inventory** (numbered certificates) is a controlled stock item with issuance logs.

## 4. Documents & e-signature (state-specific; for D-05)
- Federal odometer rules apply to titled motor vehicles; many units are
  exempt by age/type **[K]**. Neither state's e-signature acceptance for
  title documents was confirmed in research. **Open: D-05 must establish
  for ME BMV, ME IF&W, NH DMV, NH towns.**
- Buyer's order, bill of sale, affidavits (ST-A-106 removal, ST-A-126
  commercial), farm exemption copy, temp registration, warranty
  disclaimers ("as is" vs. 90-day dealer powertrain warranty), privacy
  notice, risk-based pricing notices, arbitration (if used).

## 5. Consumer-protection & dealer rules (verify)
- Doc fees: the tenant advertises "no doc fees" on powersports. Confirm
  whether either state caps or requires disclosure of doc fees **[K]**.
- Maine used-vehicle warranty rules (Maine has an implied warranty statute
  for used motor vehicles sold by dealers within price/age limits) **[K —
  critical; determine applicability to motorcycles/RVs/ATVs]**.
- Lemon laws: both states have new-vehicle lemon laws; RV/motorhome and
  motorcycle coverage differs **[K]**.
- Dealer licensing: ME and NH dealer plates/licenses by class (motor
  vehicle, trailer, recreational, ATV/snowmobile dealer registrations)
  → license registry with expiries in admin settings.
- Maine Unfair Trade Practices Act; NH Consumer Protection Act (UDAP).
- Telemarketing/texting: federal TCPA plus state rules **[K]**.

## 6. Payroll / employment (for payroll provider integration)
- ME and NH payroll rules differ (NH has no broad-based income tax on
  wages) **[K]**; employees working across stores in both states need
  per-shift work-state tracking in the time clock.

## 7. Verification backlog (feeds D-04/D-05/D-09)
1. Current ME sales tax rate and any 2026 changes.
2. ME trade-in credit rules per vehicle type.
3. ME and NH title thresholds for trailers and model-year cutoffs.
4. NH OHRV/snowmobile/boat registration agent programs for dealers.
5. ME municipal excise tax computation (mil rate by model year) — disclosure only?
6. ME implied warranty statute scope for each unit class.
7. Doc fee rules in both states.
8. Electronic signature acceptance per agency.
9. Watercraft exemption (STA113) and excise rules.
10. Equipment registration (special mobile equipment) rules.

## Sources
- Maine Revenue Services — Immediate removal affidavit ST-A-106 (Dec 2025): https://www.maine.gov/revenue/sites/maine.gov.revenue/files/inline-files/STA106 Imm Removal 12 _2025.pdf
- Maine IB 24 Vehicle Dealers (Dec 2025): https://www.maine.gov/revenue/sites/maine.gov.revenue/files/inline-files/IB24%20FINAL%20Vehicle%20Dealers_2025_12_22.pdf
- Maine IB 42 Original Registration of Vehicles: https://www.maine.gov/REVENUE/salesuse/IB42OriginalRegistrationofVehicles10282019.pdf
- Maine IB 59 Farming, Fishing, Wood Harvesting & Mining (Mar 2026): https://www.maine.gov/revenue/sites/maine.gov.revenue/files/inline-files/IB59 Farming Fishing Wood Harvesting and Mining 2026_03_11.pdf
- Maine ST-A-126 Commercial Affidavit: https://www.maine.gov/REVENUE/salesuse/exemptions/New Exemptions Documents/STA126CommercialAffidavitofExemption01012017.pdf
- Maine STA129 Dealer–Tribal Member: https://www.maine.gov/revenue/sites/maine.gov.revenue/files/inline-files/STA129%20Dealer-Tribal%20Member_FINAL_12292022_0.pdf
- Maine IF&W ATV laws & registration: https://www.maine.gov/ifw/atv-snowmobile/atv/laws-rules.html
- Maine IF&W ATV Dealer Registration application: https://www.maine.gov/IFW/docs/ATV Dealer Registration and License Application.pdf
