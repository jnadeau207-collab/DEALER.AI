# Platform Definition Program (Phase D)

Status: **doctrine**. This program runs before any feature build. It
produces the complete, signed-off definition of the platform. It closes the
gap register in `READINESS_AUDIT.md`. Agents may draft every artifact;
humans in the named roles sign off.

## 1. Deliverables

| ID | Deliverable | Contents | Format / location | Sign-off |
|---|---|---|---|---|
| **D-00** | Program setup | Design partners (3–5 dealers, ≥1 marine with storage), SME panel, NDA/data-sharing agreements, review cadence | `docs/plan/STATUS.md` | Product owner |
| **D-01** | Product scope | Personas (~12), jobs-to-be-done, **top 60 journeys** ranked by frequency × pain, v1 scope / non-goals, launch verticals & jurisdictions (DEC-01..03) | `docs/product/` | Product owner + design partners |
| **D-02** | Module specs | One spec per module (list §2) using `docs/spec/_TEMPLATE.md`; numbered requirements; edge-case catalog; notifications; search | `docs/spec/<module>.md` | Module SME |
| **D-03** | UX definition | a) design system (tokens, components, states, density modes, themes, a11y, i18n); b) screen inventory + per-screen specs; c) customer-facing mode spec; d) keyboard maps & counter speed flows; e) print layouts; f) clickable prototype of top 20 journeys tested with ≥ 8 dealer staff | `docs/ux/` + prototype link | UX designer + design partners |
| **D-04** | Accounting pack | Full posting-rule catalog (~120 events incl. reversals), control-number/schedule model, COA mapping templates, tax engine spec + launch-state rule sets, OEM statement mappings (target brands), consolidation, period close, LIFO (DEC-07), payroll interface (DEC-08), reports for controllers (R-14 §11), **accounting golden scenarios** | `docs/doctrine/` + `docs/spec/accounting-*.md` + scenarios | Dealership CPA |
| **D-05** | Documents & signatures pack | Forms inventory per launch state with source/licensing, field maps, e-sign architecture & evidence model, ESIGN consent flow, eContracting integration design, DMV/odometer state matrix, retention | `docs/spec/documents.md` + `docs/spec/forms/` | Compliance counsel |
| **D-06** | Permissions & settings | Role templates; permission matrix (role × command × store × field); settings catalog (every configurable behavior, default, scope, who may change, effective-dating) | `docs/spec/permissions.md`, `docs/spec/settings.md` | Product owner + controller |
| **D-07** | Reports catalog | Every report: purpose, persona, filters, columns, totals, drill-down, reconciliation ties, export, schedule, permissions | `docs/spec/reports.md` | Controller + department managers |
| **D-08** | Integrations & partnerships | Partner list per launch scope, business contacts, agreements status, sandbox access, certification steps & lead times, contract specs per connector (R-07 contract) | `docs/integrations/` | Business development |
| **D-09** | Legal & compliance pack | Counsel-reviewed R-08/R-13 claims, consent text library, quiet-hours table, 8300/OFAC procedures, MSA/DPA/SLA/privacy, agent terms, insurance, data-extraction opinion, clean-room attestation | `docs/legal/` (non-privileged summaries only) | Counsel |
| **D-10** | Engineering definition | Logical data model for all modules, physical schema plan, OpenAPI, event catalog, offline sync protocol, NFRs & performance test plan, BCP/degraded mode, security threat models per module, hosting/cost, release & tenant migration process, hardware certification list | `docs/architecture/` | Tech lead + security lead |
| **D-11** | Agent definitions | Per agent: purpose, triggers, observation scope, tools (commands), tier, policies, escalation, eval set + thresholds, cost budget, metrics | `docs/spec/agents/` | Product owner + domain SME |
| **D-12** | Migration definition | Source export inventory from design partners, mapping specs, dedupe rules, reconciliation suite, cutover runbook rehearsal plan | `docs/spec/migration.md` | Controller + implementation lead |
| **D-13** | Golden scenario library | Executable scenarios per module (§3); minimum counts per module; authored by SMEs, not by the implementing agent | `docs/spec/scenarios/` | Module SME |
| **D-14** | Go-to-market & operations | Pricing validation, implementation/training/support model, SLAs, billing | `docs/strategy/` | Product owner |

## 2. Module spec list (D-02)

Platform: identity & access · tenancy/org/stores · settings · notifications &
messaging · consent ledger · documents & e-sign · search · audit & access
logs · agent runtime & approval inbox · data import/export.

Operations: parts catalog & price books · parts counter/POS · purchasing &
receiving · special orders & deposits · inventory control (counts,
transfers, replenishment) · serialized units & packages · floorplan ·
trade-ins & appraisal · CRM/leads/activities · deals & desking · F&I menu &
products · credit & lenders · compliance gates (OFAC, Red Flags, 8300) ·
service scheduling & capacity · repair orders · technician time & pay ·
warranty & service contracts · storage contracts & yard · rentals ·
e-commerce & syndication · shipping.

Finance: general ledger & periods · AR · AP · cash/drawers/banking · tax
engine · fixed assets & fleet · commissions & payroll interface ·
financial statements & OEM statements · consolidation.

## 3. Golden scenarios (D-13) — the anti-hallucination backbone

Format: `docs/spec/scenarios/<module>/<id>.yaml` (see
`docs/spec/scenarios/README.md`). Each scenario states **given** state,
**when** commands, **then** exact expected state, journal lines (account,
dept, side, cents), subledger rows, documents and messages, plus forbidden
outcomes. Minimum counts before the module's Definition Gate:

| Module class | Minimum scenarios |
|---|---|
| Accounting-impacting (parts, service, deals, AP/AR, units) | 40 each, incl. ≥ 10 reversal/unwind/edge |
| Compliance gates (consent, 8300, OFAC) | 25 each |
| Operational (scheduling, CRM, storage, rentals) | 20 each |
| Agents | eval set ≥ 100 synthetic cases each |

Scenarios are written by or with SMEs, reviewed, then **frozen**; the build
agent may not edit them (CODEOWNERS + doctrine check).

## 4. Definition Gate (exit criteria for Phase D)

1. DEC-01..DEC-15 decided.
2. D-01..D-14 complete for **v1 scope** modules, signed off by the named
   roles (sign-off recorded in `docs/plan/STATUS.md` with date).
3. Every v1 requirement has an ID and at least one golden scenario or
   acceptance test reference (traceability matrix generated by CI).
4. Prototype usability: counter sale, RO check-in, deal-to-signing and
   storage intake completed by dealer staff without help; counter sale
   ≤ 7 s human time for a scanned part.
5. Partners: sandbox access in hand for payment, credit, one distributor,
   SMS; written agreement path for lender/eContracting and target OEMs.
6. Counsel sign-off on D-05 and D-09 for launch states.
7. CPA sign-off on D-04 and accounting scenarios.
8. Readiness audit re-run: zero open S1 gaps for v1 scope.

## 5. Sequencing (suggested)

```
Weeks 1–2   D-00, DEC decisions, D-01 personas/journeys (dealer interviews)
Weeks 2–6   D-03a design system + D-03b inventory; D-04 accounting pack; D-06; D-08 outreach starts (long pole)
Weeks 4–10  D-02 module specs (parallel by module), D-13 scenarios with SMEs, D-05 forms/e-sign with counsel
Weeks 6–12  D-03f prototype + usability rounds; D-07 reports; D-10 engineering; D-11 agents; D-12 migration samples
Week 12+    Definition Gate review → Tranche 1 build starts
```
Partnership and certification (D-08) and counsel review (D-09) are the
long poles. Start them first.

## 6. Working rules during Phase D

- Agents draft; SMEs review; every draft lists **open questions**
  explicitly rather than guessing (AGENT_BUILD_PROTOCOL rule P-1).
- Each deliverable is a PR referencing its D-ID; reviewers named in
  CODEOWNERS.
- Research docs are evidence. Specs are law once signed. Doctrine is
  updated in the same PR as any spec that changes an invariant.
