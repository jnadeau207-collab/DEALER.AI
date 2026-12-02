# Readiness Audit — Can DEALER.AI be built from the current plans?

Status: **doctrine**. Date: 2026-12-02. Supersedes any implication in
MASTER_PLAN that Tranche 1 may start.

## 0. Update 2026-12-02
Launch scope decided (DEC-01/02/03/13): SR1 Companies, Maine + New
Hampshire, RV / trailers / powersports (incl. marine) / equipment / parts.
G-A1 and G-A5 are partially closed. New gaps opened by the tenant profile:
- G-C8: wholesale distribution (docks), containers, equipment rental and logistics dispatch modules are unspecified. S1 if in v1 (DEC-16).
- G-D10: the cross-border ME/NH tax and registration engine (R-15) is unverified. S1.
- G-J3: the migration source systems are unknown (Q-01). S1.

## 1. Verdict

**No. Feature building must not start yet.**

What exists is a solid *foundation*: governance (AGENTS.md), kernel laws v0,
domain research R-01..R-14, normative doctrine for accounting/state machines/
commands/governance/tenancy, ADRs, and a tested DB/kernel skeleton. In
total that is roughly **15–20% of a buildable platform definition**.

It is research-grade, not spec-grade. An engineer, human or agent, handed
these docs would still have to invent:
- every screen,
- most edge cases,
- every report,
- every setting,
- every permission,
- every form,
- every tax rule,
- every integration contract,
- the acceptance criteria for all of it.

Invention is how plausible-but-wrong dealership software gets built.

**Gate:** feature work (Tranche 1+) is blocked until the **Definition Gate**
in `PLATFORM_DEFINITION_PROGRAM.md` passes. Tranche 0 infrastructure stays,
but it is provisional and may change when the specs land.

## 2. What "full enough to build with agents" means

A module is buildable when **all** of these exist and are signed off:
1. A **module spec** with every requirement given an ID, plus edge cases, non-goals and open questions (template: `docs/spec/_TEMPLATE.md`).
2. **Golden scenarios**: executable examples written by a domain expert, independent of the code. Each gives inputs and the exact expected state, journal entries, documents and messages (`docs/spec/scenarios/`).
3. **Screen specs** for every screen the module touches, built only from the design system.
4. Every **command** in the catalog with payload schema, guards, errors and risk tier. Every **event** in the event catalog.
5. The module's slice of the **permission matrix** and the **settings catalog**.
6. Its **reports**, specified with columns, filters, totals and reconciliation ties.
7. Its **documents and forms**: the source of each legal form, plus field mappings and jurisdiction rules.
8. Its **integration contracts**, with sandbox access confirmed.
9. Its **NFRs**: performance budgets, offline behavior, audit and retention.
10. **SME sign-off** from the named reviewer role (§5).

Today **no module meets this bar**. Parts (R-01 + D-POST P-01..P-05) is the
closest, at roughly 35%.

## 3. Gap register

Severity: **S1** blocks a correct build · **S2** causes rework or a failed pilot · **S3** quality or polish.
Closure: the deliverable in `PLATFORM_DEFINITION_PROGRAM.md`.

### A. Product definition
| ID | Gap | Sev | Closure |
|---|---|---|---|
| G-A1 | No launch scope decision (which verticals, states/provinces, store sizes) — drives forms, taxes, OEMs | S1 | DEC-01..03, D-01 |
| G-A2 | No personas / jobs-to-be-done / top journeys | S1 | D-01 |
| G-A3 | No requirement IDs or acceptance criteria anywhere | S1 | D-02, D-13 |
| G-A4 | No non-goals list per release (scope creep risk) | S2 | D-01 |
| G-A5 | No design-partner dealers identified to validate specs | S1 | D-00 |

### B. UX / UI
| ID | Gap | Sev | Closure |
|---|---|---|---|
| G-B1 | No design system (tokens, components, states, density modes) | S1 | D-03a |
| G-B2 | No screen inventory or screen specs (starter inventory now in `docs/ux/screen-inventory.md`) | S1 | D-03b |
| G-B3 | Customer-facing mode (tablet handed to the customer, F&I tabletop) not specified | S1 | D-03c |
| G-B4 | Keyboard map and counter speed flows not specified or tested with real counter staff | S2 | D-03d |
| G-B5 | Print layouts (invoices, ROs, labels, packets) not designed | S2 | D-03e |
| G-B6 | Accessibility and localization (ES, FR-CA) not specified | S2 | D-03a |
| G-B7 | No clickable prototype validated with dealers | S1 | D-03f |

### C. Domain specs
| ID | Gap | Sev | Closure |
|---|---|---|---|
| G-C1 | Module specs missing for all ~25 modules (list in D-02) | S1 | D-02 |
| G-C2 | Permission matrix (role × command × store × field) not defined | S1 | D-06 |
| G-C3 | Settings/configuration catalog not defined. Dealer systems carry hundreds of settings; undefined ones become hard-coded assumptions | S1 | D-06 |
| G-C4 | Reports catalog not defined (≥ 80 reports expected) | S1 | D-07 |
| G-C5 | Notifications and messaging catalog (events → templates → channels → consent class) | S2 | D-02 |
| G-C6 | Search requirements (fuzzy part #, customer, unit, document) | S2 | D-02 |
| G-C7 | Unit FSM v1 (K-05..K-08), especially financed delivery under contracts in transit | S1 | D-04, kernel |

### D. Accounting
| ID | Gap | Sev | Closure |
|---|---|---|---|
| G-D1 | Posting rules cover ~22 events; a full DMS needs ~120+ (every document type × payer × reversal) | S1 | D-04 |
| G-D2 | Control-number / schedule model not specified (R-14 §1) | S1 | D-04 |
| G-D3 | Sales tax engine: rule model, launch-state rule sets, trade-in credit, caps, exemptions, returns data | S1 | D-04 |
| G-D4 | LIFO support decision and the conformity implications | S2 | DEC-07 |
| G-D5 | OEM financial statement mappings | S2 | D-04 |
| G-D6 | Multi-entity consolidation and eliminations | S2 | D-04 |
| G-D7 | Payroll scope (integrate vs. native) | S2 | DEC-08 |
| G-D8 | Chargeback reserve and incentive recognition policies | S2 | D-04 |
| G-D9 | No dealership-specialist CPA has reviewed anything | S1 | D-00 |

### E. Documents and signatures
| ID | Gap | Sev | Closure |
|---|---|---|---|
| G-E1 | Forms inventory per launch state (buyer's order, title/registration, odometer, boat/OHV registration, waivers, storage/rental agreements) | S1 | D-05 |
| G-E2 | E-signature architecture and evidence model; ESIGN consumer consent flow | S1 | D-05 |
| G-E3 | eContracting path through a lender network (authoritative copy, vault) | S1 | D-05, G-F |
| G-E4 | State matrix of DMV e-signature and odometer rules | S1 | D-05 |
| G-E5 | Source and licensing of legal form text | S1 | D-05 |

### F. Integrations and partnerships (not codeable by agents)
| ID | Gap | Sev | Closure |
|---|---|---|---|
| G-F1 | No partner agreements or sandbox access: payment processor, credit aggregator, lender network/eContracting, F&I product providers, distributors, EPCs, SMS (10DLC), carriers | S1 | D-08 |
| G-F2 | No OEM relationships (warranty claims, unit ordering, statements, recalls) for target brands | S1 | D-08 |
| G-F3 | Price-file access: vendor permission and formats for real files (licensing) | S1 | D-08 |
| G-F4 | Certification lead times unknown, so the plan dates are unknown | S1 | D-08 |

### G. Legal and compliance
| ID | Gap | Sev | Closure |
|---|---|---|---|
| G-G1 | No counsel review of R-08 / R-13 claims | S1 | D-09 |
| G-G2 | Customer contract (MSA), DPA, SLA, privacy policy, acceptable-use terms for agents | S1 | D-09 |
| G-G3 | TCPA consent text library and quiet-hours law table | S1 | D-09 |
| G-G4 | Legal opinion on extracting dealer data from prior vendors for conversion | S1 | D-09 |
| G-G5 | Insurance (cyber, E&O); entity structure; IP assignment for contributors | S2 | D-09 |
| G-G6 | Repository license and clean-room attestation process | S2 | D-09 |
| G-G7 | Git history still names a competitor (AGENTS §5): history rewrite before production | S2 | ops task |

### H. Engineering
| ID | Gap | Sev | Closure |
|---|---|---|---|
| G-H1 | Physical schema exists only for the foundation; no full logical model across modules | S1 | D-10 |
| G-H2 | API spec (OpenAPI) and event catalog | S1 | D-10 |
| G-H3 | Offline sync protocol (command queue semantics, conflicts, which commands are offline-safe) | S1 | D-10 |
| G-H4 | NFRs: load profiles, data volumes (price books of millions of rows), performance test plan | S2 | D-10 |
| G-H5 | Bend 2 toolchain pin and proof CI (K-00) | S1 | kernel |
| G-H6 | Business continuity: degraded mode for counter/service, RPO/RTO, ransomware posture, status page | S1 | D-10 |
| G-H7 | Hosting, cost model, environments, release process, feature flags, tenant migrations | S2 | D-10 |
| G-H8 | Hardware certification list (printers, drawers, scanners, terminals, tablets) | S2 | D-10 |

### I. Agents
| ID | Gap | Sev | Closure |
|---|---|---|---|
| G-I1 | Per-agent specs: tools, triggers, policies, escalations, metrics | S1 | D-11 |
| G-I2 | Eval datasets (synthetic) and pass thresholds before any agent ships | S1 | D-11 |
| G-I3 | Model and provider policy, cost budgets, data handling with model vendors (DPA, no-training terms) | S1 | D-11, D-09 |

### J. Migration
| ID | Gap | Sev | Closure |
|---|---|---|---|
| G-J1 | No real source export samples (need design-partner exports under NDA, dealer-owned data) | S1 | D-12 |
| G-J2 | Mapping specs per source export format | S1 | D-12 |

### K. Business and operations
| ID | Gap | Sev | Closure |
|---|---|---|---|
| G-K1 | Pricing validated with dealers | S2 | D-14 |
| G-K2 | Implementation, training and support model (Mon–Sat coverage is the market norm) | S2 | D-14 |
| G-K3 | Billing system for our own subscriptions | S3 | D-14 |

## 4. If agents build it from today's docs — predicted outcome

| Area | What agents would produce | Why it's dangerous |
|---|---|---|
| Accounting | Postings that balance but use wrong accounts, departments or timing; tax computed naively; no control numbers | The books balance and are wrong. That is the worst failure because nobody notices until the CPA does |
| UI | Hundreds of inconsistent screens, generic CRUD and slow counter flows | Fails the counter speed test and dealer demos |
| Forms | Invented legal text and wrong state forms | Regulatory and legal exposure |
| Integrations | Mocked APIs that look done | Integrations fail on first contact with real partners |
| Edge cases | Happy paths only: partial receipts, supersessions, split-pay ROs, unwinds, rehashes, short-pays | Pilot dealers hit them on day 1 |
| Tests | Tests derived from the implementation (self-confirming) | Green CI, wrong behavior |
| Security | Missing tenant context in jobs; PII in logs | Safeguards violations |
| Scope | Gold-plating some areas, silently skipping others | Uneven product; false "done" |

Controls: `AGENT_BUILD_PROTOCOL.md`.

## 5. Human roles that cannot be replaced by agents

Agents can draft every deliverable. Sign-off requires these roles:
- **Product owner:** final scope and priorities (the founder).
- **Dealership-specialist CPA / controller:** D-04, accounting golden scenarios.
- **F&I / consumer-finance compliance counsel:** D-05, D-09, TCPA, 8300, ESIGN.
- **Service manager and parts manager** at design-partner stores: D-02 service/parts specs, D-03 flows.
- **Sales/F&I manager** (specialty dealer): deal, desking and menu flows.
- **UX designer:** D-03.
- **Security lead:** D-10 security, threat models.
- **Business development:** D-08 partnerships.

## 6. Decisions required from the founder (blocking)

Tracked in `docs/plan/DECISIONS.md`.
