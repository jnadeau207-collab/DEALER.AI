# Decision Log (blocking product decisions)

Status: **doctrine**. Each decision is owned by the product owner; the
recommendation is a default to accept or override. Record the decision,
date and rationale in place. Undecided items block the listed deliverables.

| ID | Decision | Options | Recommendation | Blocks | Status |
|---|---|---|---|---|---|
| DEC-01 | Launch verticals | Powersports / marine / OPE / RV / trailers / golf | Powersports + marine (+ OPE parts/service) | D-01, D-02, D-08 | open |
| DEC-02 | Launch jurisdictions | 1–3 US states (+ CA province later) | Start with the founding team's home state + 2 neighbors (e.g. ME, NH, MA) to bound forms/tax/DMV | D-04, D-05, D-09 | open |
| DEC-03 | Launch customer profile | single-store vs. groups; store size | Single and 2–5-store independents | D-01, D-06 | open |
| DEC-04 | First lender network / eContracting rail | network A vs. B vs. none (paper RISC in v1) | Paper/wet-ink RISC with credit-app submission in v1; eContracting in v1.1 after partnership | D-05, D-08 | open |
| DEC-05 | Payment processor | general processor vs. specialty processor with surcharge/dual pricing | One general processor with cloud-paired terminals | D-08 | open |
| DEC-06 | Credit/compliance aggregator | — | One aggregator providing soft/hard pull + OFAC + Red Flags | D-08 | open |
| DEC-07 | LIFO in v1 | none / year-end adjustment entries / native pools | Year-end adjustment entries with CPA computation | D-04 | open |
| DEC-08 | Payroll | native vs. provider integration | Provider integration; native commissions/flag pay | D-04 | open |
| DEC-09 | Native mobile vs PWA | PWA / native shell | PWA first; native shell only if hardware/offline demands | D-10 | open |
| DEC-10 | Kernel fallback policy | block on Bend vs. TS reference in prod | TS reference in prod behind contract, Bend proofs + differential tests gate releases (ADR-0002) | D-10 | open |
| DEC-11 | Hosting | cloud provider/region | One major cloud, US region, managed Postgres | D-10 | open |
| DEC-12 | Pricing | per-store vs. per-user vs. hybrid | Per-store unlimited users + agent usage | D-14 | open |
| DEC-13 | Design partners | which 3–5 dealers | Founder's network; at least one marine with storage | D-00 | open |
| DEC-14 | Canada in year 1 | yes/no | No; design for jurisdiction packs | D-04, D-09 | open |
| DEC-15 | Storage/marina depth in v1 | basic contracts vs. full yard/slip ops | Full storage contracts + yard map; slips later | D-02 | open |
