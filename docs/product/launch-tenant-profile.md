# Launch Tenant Profile — SR1 Companies

Status: research (D-00/D-01 input). Built from **public sources only**,
retrieved 2026-12-02. Facts marked **[?]** conflict between sources or need
internal confirmation. No internal financial or customer data belongs here
(AGENTS.md §1: synthetic data only in code and tests).

SR1 Companies is DEALER.AI's founding design partner and first tenant. The
platform's v1 scope is defined by SR1's operations.

## 1. Company

| Item | Public information |
|---|---|
| Origin | Founded as Scott's Recreation by Scott Lanpher in 2004, Manchester, ME (RVs: travel trailers, fifth wheels, toy haulers). A trailer OEM's dealer page says "in business since 1994" **[?]** |
| Growth | 2011 bought the Turner, ME location · 2016 Reid Lanpher GM of Turner · 2019 Hermon, ME opened · 2021 Orono, ME opened · Loudon, NH trailers from 2022 (per trailer OEM page) |
| Ownership | 2021 sold to employees: an **ESOP (employee-owned)**. Reid Lanpher President & CEO |
| Brand | 2024 rebrand from Scott's Recreation to **SR1 Companies**, with segment brands |
| Segment brands | SR1 RV · SR1 Trailers · SR1 Powersports · SR1 Equipment · SR1 Parts (site "coming soon") · SR1 Docks · SR1 Containers · SR1 Logistics |
| Affiliates (listed, described as not part of SR1) **[?]** | Maine Equipment Rentals · Ride North Recreation · Ride North Harley-Davidson · Priority Tractor & Equipment (Caribou) |
| Recognition | Possible "Best Places to Work in Maine 2025" badge image **[?]** |
| Web stack (public clues) | Powersports site footer credits a specialty dealer platform vendor that also sells a DMS (named in the out-of-repo competitive study). Corporate site appears Webflow-hosted. Older inventory showroom on a third-party listing tool. **The DMS and accounting system in use is not public → internal question Q-01** |

## 2. Locations (public listings; addresses vary by division page)

| Location | State | Divisions (public) | Notes |
|---|---|---|---|
| Turner (Auburn Rd, multiple suites) | ME | RV, Trailers, Tractors, Heavy Equipment, **Powersports**, Containers, **Docks**, Logistics | Flagship, broadest mix. Kubota engine service network listing |
| Manchester (Western Ave / Range Way) | ME | RV, Trailers | Founding store. Maine Equipment Rentals at Range Way |
| Hermon (Page Rd W / Contractor Dr) | ME | Trailers, Containers | Maine Equipment Rentals (Freedom Pkwy) nearby |
| Orono (Stillwater Ave / Main St) | ME | Tractors, Heavy Equipment (RV also listed on one page **[?]**) | |
| Houlton | ME | Trailers, Equipment/attachments | |
| Caribou | ME | Equipment (mowers line listed) | May be the affiliate Priority Tractor & Equipment **[?]** |
| Loudon (Route 106N, several addresses; Wales Bridge Rd) | NH | Equipment, RV, Trailers, Containers | Cross-border hub |
| Epsom (Dover Rd) | NH | **Powersports**, Docks | Second powersports store |

Roughly **8 rooftops / ~15 division-sites across 2 states**. Inter-store unit
transfers are priced publicly (e.g. a transfer fee from Loudon, NH to Hermon,
ME), so cross-state transfers are routine.

## 3. Segments, lines and implications

User-stated segments: **RV, trailers, powersports (marine handled within
powersports), equipment, parts.** Public sources add docks, containers,
rentals and logistics.

| Segment | Public evidence of lines (third-party listings may be stale) | Platform implications |
|---|---|---|
| **RV** | Towables (travel trailers, fifth wheels, toy haulers); listings name Forest River, Keystone, Heartland and others, and motorized (Thor Motor Coach) **[?]** | Units with VIN, weights (GVWR/UVW, relevant to registration), floorplan-heavy, PDI on towables, warranty with RV OEMs *and* component makers (appliances, axles, A/C), long service cycles awaiting OEM warranty parts. Consignment possible. Storage less central. |
| **Trailers** | Authorized Diamond C dealer (since 2019; Loudon 2022). Sure-Trac and PJ dump/equipment trailers in NH listings | High-volume, lower-ticket serialized VINs. Title thresholds by weight differ in ME vs NH. Often **commercial buyers** (contractors) → tax exemptions, house accounts, fleet pricing. NH sales tax-free pickup makes **delivery/pickup state matter for tax**. Parts: axles, brakes, lights, hitches. |
| **Powersports** (incl. marine) | Can-Am, Polaris, Sea-Doo, BLP Moto, Rawrr (e-moto), GhostCat (e-bikes), snowmobiles, PWC, boats; Turner + Epsom | Multi-OEM warranty and ordering. **ATV/snowmobile/watercraft registration through the state wildlife agency (ME) and NH equivalents, not DMV**. Boats with trailers and motors as **multi-serial packages**. Seasonal: snow vs summer. Used buying ("sell to us"), "no doc fee" marketing, 90-day powertrain warranty on used (dealer-obligor warranty → accrual). F&I with soft-pull prequal online. |
| **Equipment** | TYM tractors (described as a top TYM dealer), Solis, Wacker Neuson (compact/mini skid steers), New Holland / Massey Ferguson / McCormick listings at Turner **[?]**, Stinger and other attachments, snowblowers, Exmark mowers (Caribou) | **Hour meters** not odometers. **Serialized attachments** sold with or separately from tractors → packages again. **Agricultural / commercial sales-tax exemption certificates** (ME farm exemption card, valid up to 4 years; affidavit per sale). Commercial financing (OEM captive / commercial lenders). Equipment rental and rent-to-own. Service is field-service heavy (mobile service trucks). Parts for OPE + compact equipment. |
| **Parts** | SR1 Parts e-commerce "coming soon" | Multi-vendor price books across five segments (RV, trailer, powersports, equipment, docks), shared and per-store stock, inter-store transfers, web store. |
| **Docks** (part of powersports per user) | "Maine's #1 aluminum dock & boat lift dealer & **distributor**"; "Become a Dealer" | **Wholesale distribution** (B2B dealer customers, dealer price levels, freight), retail sales with **installation**, and probably **seasonal install/removal service** → recurring service contracts. |
| **Containers** | Sales (and likely rentals) at Turner, Hermon, Loudon | Serialized by ISO 6346 container number (with check digit); delivery logistics; rental recurring billing; possibly modifications (doors/shelving) as work orders. |
| **Rentals** | Maine Equipment Rentals (Manchester, Hermon) — affiliate **[?]** | Equipment rental: time-based, damage waiver, delivery, meter-in/out; fleet depreciation; rental-to-sale. |
| **Logistics** | SR1 Logistics (Turner) | Delivery and transfer dispatch, trailer hauling, delivery fees, driver assignment, proof of delivery. |

## 4. What this changes in the plan

1. **Launch jurisdictions are Maine + New Hampshire** (DEC-02 decided).
   Cross-border tax and registration rules are core, not edge cases (R-15).
2. **Launch verticals: RV, trailers, powersports (incl. boats/PWC/docks),
   equipment, parts** (DEC-01 decided). The earlier "marine as its own
   beachhead" positioning is superseded. **Seasonal storage is demoted**
   until SR1 confirms it is a business line (Q-08).
3. **Multi-entity, multi-state from day one**: ~8 rooftops, possible
   separate legal entities per state or division, affiliates, ESOP
   reporting needs (Q-02, Q-03).
4. **Commercial/B2B is significant**: contractors buying trailers and
   equipment, dealers buying docks wholesale. AR house accounts, terms,
   credit limits, exemption certificates, and dealer price levels move
   into v1.
5. **New domains not in the earlier research**: wholesale distribution
   (docks), containers, equipment rental (if affiliate is in scope),
   logistics dispatch, installation services, hour-meter equipment,
   serialized attachments, dealer-obligor used warranties.
6. **Migration source**: the powersports website runs on a specialty
   platform vendor that also sells a DMS. Whether SR1 runs that DMS, a
   different DMS per division, or separate accounting software decides
   D-12 (Q-01).
7. **Partnerships (D-08) shortlist** comes from SR1's actual OEMs, lenders,
   floorplan providers and distributors (Q-04..Q-07).

## 5. Internal questions for SR1 (only SR1 can answer)

| ID | Question | Why it matters |
|---|---|---|
| Q-01 | Which DMS(s), accounting system, CRM, website/inventory tools and rental software run today, per division? | Migration source, integration list, replacement scope |
| Q-02 | Legal entity structure: one company or several (per state/division)? Which affiliates should be in scope? | Multi-entity GL, consolidation, intercompany, tax registrations |
| Q-03 | ESOP reporting obligations that touch the books (valuation support, repurchase obligation tracking)? | Reporting/statement requirements |
| Q-04 | OEM list per segment, including which require warranty claims, unit ordering or financial statements through their portals | D-08 partnerships, warranty module scope |
| Q-05 | Floorplan lenders per segment | Floorplan connector, curtailment rules |
| Q-06 | Retail lenders and F&I providers used (and any lender network for eContracting) | DEC-04, DEC-06 |
| Q-07 | Parts distributors and price-file vendors per segment | Price-book connectors |
| Q-08 | Is seasonal storage a business line? Dock installation/removal? Container rentals? | v1 scope |
| Q-09 | Users per location and role; number of technicians; field service trucks | Licensing model, permissions, mobile scope |
| Q-10 | Volumes: units sold per year per segment, ROs per month, parts invoices per day, SKUs stocked | NFR sizing |
| Q-11 | Payroll provider and how techs and salespeople are paid | DEC-08, commissions |
| Q-12 | Current month-end close: how long, what is reconciled by hand, biggest pain | Success metrics for v1 |
| Q-13 | How inter-store and cross-state transfers are accounted for today | Inventory/transfer posting rules |
| Q-14 | Who signs off for SR1: controller/CPA, service, parts, sales/F&I, IT | D-00 SME panel |

## Sources
- SR1 Companies home & locations: https://www.sr1companies.com/ · https://www.sr1companies.com/locations
- SR1 Powersports (history, platform credit): https://www.sr1powersports.com/About/Our-Dealership
- SR1 Docks (ESOP, rebrand, distributor): https://www.sr1docks.com/about-us
- Trailer OEM dealer pages: https://www.diamondc.com/dealers/scotts-recreation · https://www.diamondc.com/dealers/sr1-trailers/
- Equipment listings: https://www.allmachines.com/dealers/view-all?name=SR1+Equipment · https://stingerattachments.com/dealer-locator/sr1-equipment/ · https://www.exmark.com/dealers/me/caribou/priority-tractor-and-equipment
- RV listings: https://www.rvusa.com/rv-dealers/scotts-recreation-hermon-me-04401-d42510
