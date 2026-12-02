# Decision Log (blocking product decisions)

Status: **doctrine**. Each decision is owned by the product owner; the
recommendation is a default to accept or override. Record the decision,
date and rationale in place. Undecided items block the listed deliverables.

| ID | Decision | Options | Recommendation | Blocks | Status |
|---|---|---|---|---|---|
| DEC-01 | Launch verticals | Powersports / marine / OPE / RV / trailers / golf | **Decided 2026-12-02:** RV, trailers, powersports (marine/boats/PWC/docks inside powersports), equipment (tractors, compact/heavy equipment, attachments, OPE), parts | D-01, D-02, D-08 | decided |
| DEC-02 | Launch jurisdictions | 1–3 US states (+ CA province later) | **Decided 2026-12-02:** Maine + New Hampshire (R-15) | D-04, D-05, D-09 | decided |
| DEC-03 | Launch customer profile | single-store vs. groups; store size | **Decided 2026-12-02:** multi-location, multi-state, multi-division group (launch tenant ~8 rooftops) — multi-entity and inter-store transfers are v1 | D-01, D-06 | decided |
| DEC-04 | First lender network / eContracting rail | network A vs. B vs. none (paper RISC in v1) | Paper/wet-ink RISC with credit-app submission in v1; eContracting in v1.1 after partnership | D-05, D-08 | open |
| DEC-05 | Payment processor | general processor vs. specialty processor with surcharge/dual pricing | One general processor with cloud-paired terminals | D-08 | open |
| DEC-06 | Credit/compliance aggregator | — | One aggregator providing soft/hard pull + OFAC + Red Flags | D-08 | open |
| DEC-07 | LIFO in v1 | none / year-end adjustment entries / native pools | Year-end adjustment entries with CPA computation | D-04 | open |
| DEC-08 | Payroll | native vs. provider integration | Provider integration; native commissions/flag pay | D-04 | open |
| DEC-09 | Native mobile vs PWA | PWA / native shell | PWA first; native shell only if hardware/offline demands | D-10 | open |
| DEC-10 | Kernel fallback policy | block on Bend vs. TS reference in prod | TS reference in prod behind contract, Bend proofs + differential tests gate releases (ADR-0002) | D-10 | open |
| DEC-11 | Hosting | cloud provider/region | One major cloud, US region, managed Postgres | D-10 | open |
| DEC-12 | Pricing | per-store vs. per-user vs. hybrid | Per-store unlimited users + agent usage | D-14 | open |
| DEC-13 | Design partners | which 3–5 dealers | **Decided 2026-12-02:** SR1 Companies is the founding design partner and launch tenant (`docs/product/launch-tenant-profile.md`); add 2–4 outside dealers later for breadth | D-00 | decided |
| DEC-14 | Canada in year 1 | yes/no | No; design for jurisdiction packs | D-04, D-09 | open |
| DEC-15 | Storage/marina depth in v1 | basic contracts vs. full yard/slip ops | Demoted: only if SR1 confirms storage as a business line (Q-08) | D-02 | open |
| DEC-16 | Adjacent lines in v1 scope | docks wholesale distribution & install, containers (sales/rental), equipment rental, logistics dispatch | Include docks wholesale + install and container sales in v1; equipment rental and logistics dispatch v1 if the affiliate/division is in scope (Q-02, Q-08) | D-01, D-02 | open |
| DEC-17 | Affiliates as tenants or entities | separate tenants vs. entities in one tenant | Entities within one tenant with intercompany, if under common control (Q-02) | D-04, D-06 | open |
| DEC-18 | Migration source(s) | per Q-01 | Decide after SR1 inventories current systems | D-12 | open |
