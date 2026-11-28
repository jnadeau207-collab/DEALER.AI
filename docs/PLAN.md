# Clean-Room Competitive Rewrite of Lizzy (nizeX) — Plan

> Status: saved plan / starting point. To be expanded into a MASTER_PLAN with detailed tranches.

This is a clean-room effort: we reconstruct the *problem space and required capabilities* from public information and domain knowledge, then design a superior system. No reverse-engineering of Lizzy's code, data model, or proprietary internals.

## 1. Competitor Profile

**Lizzy (MyLizzy / Lizzy BMS / Lizzy Complete) is a web-based, all-in-one Dealer Management System (DMS) + CRM from nizeX, Inc.** (McDonough/Jackson, GA area). It has been around since ~2005–2009 (first web-based powersports DMS), with 20+ years of industry presence. It targets independent and specialty dealers far more than franchise auto: Powersports, Outdoor Power Equipment (OPE/Lawn & Garden), Agriculture, Golf Carts, RVs, Trailers, Marinas/Boats, and some Automotive/independent used-unit dealers. It is *not* a modern franchise-auto heavyweight (CDK, Reynolds, Tekion, etc.).

It is sold as one integrated platform ("Lizzy Complete") where modules are enabled rather than bolted on. Everything runs in a browser (claimed cross-platform: Windows/Mac/Linux/tablets/mobile web). Data is hosted by nizeX; they emphasize data ownership/portability and "no holding data hostage." Pricing is concurrent-user based (example ~$140/mo for a small setup) + mechanic-only seats (~$35/user/mo) + multi-location fee (~$100/mo flat) + setup fee historically $2,500–$3,000 per store/location (includes data conversion/training). Support is Mon–Sat. They run their own business on it.

## 2. Full Capability Set (from public sources)

### Core platform traits
- Fully integrated single database: enter once, available everywhere in real time.
- Multi-location / multi-store support (shared ops or separate financials/EINs).
- Role-based permissions (customizable + simplified non-customizable "Mechanic Only" seats).
- Integrated calendar (individual + departmental), email, chat/presence.
- Customer web portal / ticketing.
- Mobile companion apps (iOS-focused): Lizzy Service (check-in, photos, voice notes, signatures, VIN search, appointments, internals), Lizzy Count (cycle counting, adjustments, bin moves, photos), Lizzy Receipt, Lizzy Payroll, Lizzy Assistant, older CRM/Calendar variants. Browser access on phones/tablets; not a full native mobile DMS.
- Automatic manufacturer price-file updates (300+ and growing).
- Gift card processing (in-house or with specific card formats/swipers).
- Scan tags / barcode / unit tags for service and inventory.
- Multi-lingual / customized GUI claims historically.
- Double-entry general ledger built in (not just export to QuickBooks).

### CRM / Customer lifecycle
- Full contact history (calls, emails, texts, quotes, opportunities, service, sales).
- Lead/opportunity tracking, sales progress.
- Mass email, automated emails (special orders received, receipts, promotions, surveys, events).
- Follow-up, post-sale, and service communications.
- Customer portal for tickets/status.

### Inventory / PDM (Product Data Management)
- Parts + major/serialized units (VIN/serial tracking, new/used/demo/rental).
- Real-time inventory movement with transactions; multi-bin/location; automatic stock-level maintenance.
- Assembly module.
- Detailed tracking, supersessions, NLA, MAP, backorders, promised/on-order quantities.
- Unit details: year, model, condition, odometer/hours, engine specs, colors, accessories, images, fees.
- Cycle counting and adjustments (mobile app support).
- Vendor integrations for real-time inventory check, direct order export, one-click status (aftermarket suppliers, CODIS, EZ-Link, merX open interface, etc.).

### Sales / Unit Sales / F&I
- Front-end sales, quotes, major unit sales, serialized sales.
- Full F&I package + centralized forms library (state + custom forms).
- Soft-pull / prequalification integration (700Credit: FICO + full file without hard inquiry/SSN/DOB in some flows; aligned to preferred bureaus).
- MenuMetric integration for digital F&I menus/presentation/analytics (deal data flow from Lizzy).
- Invoicing (professional, payments tracking, deposits).
- Cash drawer controls.
- Consignment support in some verticals.

### Service / Warranty / Fixed Ops
- Service tickets / repair orders (customer + internal).
- Technician / mechanic scheduling and labor tracking/time clock integration.
- Parts requesting/pulling/delivery to tech, estimates, approvals, promised-by dates.
- Pickup & delivery scheduling/tracking.
- Photos, voice notes of customer concern, signatures/disclaimers (mobile).
- Warranty claims (setup, create, complete, pay; unit-level and extended warranty handling, taxes).
- Service list management, logging calls on open tickets, expensing internals or charging to sales.

### Accounting / Back-office
- Full suite: GL (double-entry), AP, AR, checking, petty cash, budgeting, expense reports.
- Real-time financial reporting and dozens of built-in reports.
- Payroll (integrated time clock, calendar/scheduler; native flat-rate/commission/salary claims).
- Invoicing + payment tracking.
- Cash drawer.

### Rental
- Dedicated rental module/workflows.

### Shipping / Fulfillment / E-commerce
- Full order-to-pick-to-ship workflow.
- Label generation and tracking (UPS, FedEx, Stamps.com/USPS).
- Webstore order retrieval → invoice creation → packing/shipping → tracking push-back.
- Direct integrations historically listed: 3D Cart, ARI Endeavor / WebsiteSmart, AutoRevo, D2M, Dealer Spike, Firestorm, Magento / Adobe Commerce, VNext, ChannelAdvisor (parts push + order return), PartSmart (parts lookup), others via API.
- Real-time inventory sync to webstores; special-order notifications.

### Other / Supporting
- Reporting (sales overview, inventory, financials, technician performance, etc.).
- Sales campaigns / surveys.
- Petroleum Jobber module (historical mention).
- Data conversion on setup.
- API (REST/JSON, documented ~2017, still referenced): orderdetails, orderstatus, submitorder, inventoryfeed, inventoryitem, externalorders, serializedunits (with location/webstore/date filters, images, rich unit data). Customer-granted API keys for partners/webstores.
- Recent/partner mentions: Gravity Payments (payments, signature capture, surcharging guidance), MenuMetric (F&I), 700Credit (credit/soft pulls), Solid Commerce / Channels Manager (inventory/products flow).

### What it is *not* (from public positioning and gaps)
- Not deeply OEM-franchise certified or heavy on modern digital retailing / desking tools typical of big auto DMS.
- Limited evidence of modern AI/agent orchestration, natural-language interfaces, autonomous workflows, or rich event-driven agent APIs. It is a traditional integrated DMS with some automation (emails, price files, order flows) and a basic REST API oriented toward e-commerce/inventory/order exchange, not agent-first design.
- Mobile is companion apps + browser, not a full modern mobile-first or offline-capable experience.
- UX and architecture feel dated relative to 2020s SaaS (web-based since 2009, incremental updates).
- Public materials are sparse/outdated in places; many pages date to 2012–2018 with some 2025–2026 partner announcements.

## 3. Clean-Room Competitive Rewrite Positioning

We are building the modern, agent-first replacement. Lizzy's strength is genuine breadth in one database for specialty/independent dealers (parts-heavy + serialized units + service + real accounting + rental + e-com). Its weaknesses (from an outsider's view) are age of UX/architecture, limited agent/AI surface, a concurrent-user pricing model that can feel restrictive, thinner modern auto digital-retail/OEM depth, and reliance on a relatively narrow set of integrations versus a modern open platform.

### High-level plan pillars (to be expanded into detailed tranches / MASTER_PLAN style)

1. **Core Domain Model** — Unified document/timeline-style records for Customers, Units (serialized + attributes + history), Parts/Inventory (locations/bins/assemblies), Service Tickets/Jobs, Deals/Quotes/Invoices, Accounting entries, Rentals, Warranties. Event-sourced or strongly auditable so agents can reason over history.
2. **Agent-Native Architecture** — First-class tools/APIs for agents: structured actions (create ticket, schedule tech, pull parts, soft-pull credit, generate F&I menu, ship order, post journal entry, etc.), observation of state, natural-language + structured interfaces, tool-calling safe sandboxes, multi-agent orchestration (sales agent, service agent, inventory agent, finance agent). Event bus so agents react to real-world changes.
3. **Modern Stack & UX** — Browser + excellent native mobile (offline-capable where it matters: lot inventory, service check-in). Real-time collaboration, excellent search, customizable but opinionated workflows. Clean concurrent or seat + usage pricing that feels fair.
4. **Integrations & Extensibility** — Open, well-documented APIs + webhooks + connectors for the same ecosystem (webstores, PartSmart-style, shipping, credit/F&I, payments, manufacturer price files) plus modern ones (marketplaces, digital retailing, accounting exports if desired, AI vision for unit condition, etc.). Easy data import/export and portability.
5. **Vertical Focus + Expansion** — Start with the same core verticals Lizzy owns (powersports/OPE/marina/independent auto) where the full stack (parts + units + service + rental) is most valuable, then expand. Manufacturing/export and CAD-adjacent ideas can be future differentiators if relevant to the broader work.
6. **Differentiation Levers** — True agent autonomy for repetitive work (lead response, appointment booking, parts chasing, warranty submission, inventory alerts, follow-ups); superior mobile/lot experience; real-time visibility and reporting that agents can also consume; transparent, dealer-owned data; faster iteration and modern security/compliance.

## 4. Next Steps

- [ ] Produce a full capability matrix (Lizzy feature → our target feature + agent enhancement).
- [ ] Draft the high-level system architecture and data model.
- [ ] Define the first tranche (MVP core: customers + inventory/units + basic CRM + service tickets + invoicing) with agent surfaces.
- [ ] Competitive teardown of UX flows observable publicly + obvious pain points.
- [ ] Pricing/packaging sketch and go-to-market for the same dealer base.

Open question: where to start the detailed plan (data model, agent tool surface, first tranche plan, F&I/credit flows, service workflow, etc.).
