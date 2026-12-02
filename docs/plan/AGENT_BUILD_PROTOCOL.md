# Agent Build Protocol

Status: **doctrine**. This protocol sets how AI coding agents build DEALER.AI
safely. It extends AGENTS.md; where they conflict, AGENTS.md wins.

## 1. Failure modes of agent-built software and the control for each

| # | Failure mode | Control |
|---|---|---|
| F-1 | **Invention:** filling spec gaps with plausible guesses (tax rules, form text, account choices, edge-case behavior) | P-1 no-invention rule; open-question log; build blocked on S1 unknowns |
| F-2 | **Self-confirming tests:** tests derived from the code they test | P-3 frozen golden scenarios written independently; mutation testing; property/differential tests |
| F-3 | **Balanced-but-wrong books** | Kernel laws + DB triggers (structural); golden journals per scenario; continuous subledger == GL; CPA-reviewed scenarios |
| F-4 | **UI inconsistency and drift** | P-5 UI only from design-system components; screen spec required; visual regression snapshots; lint bans raw styling |
| F-5 | **Fake integrations** (mock-only, "works on my mock") | P-6 contract tests against the partner sandbox; connector "done" requires a recorded sandbox run |
| F-6 | **Silent partial implementation / false "done"** | P-4 traceability: every requirement ID → test IDs; CI fails on untested v1 requirements; Definition of Done checklist |
| F-7 | **Doc/code drift** | Generated registries (command catalog, events, permissions) checked by `doctrine_check.py`; same-PR doctrine updates |
| F-8 | **Security regressions** (missing tenant context, PII in logs, secrets) | Cross-tenant suite on every command/read model; log redaction tests; secret scanning; human security review on S3-data and Tier 3 paths |
| F-9 | **Context loss across long sessions / auto-compaction** | Small work units bounded by one spec section; each PR cites spec + requirement IDs; `docs/plan/STATUS.md` ledger records state so a fresh agent can resume |
| F-10 | **Legal text authored by a model** | P-7 forbidden: legal/regulatory text comes only from counsel or issuing agencies, stored with provenance |
| F-11 | **Gold-plating and scope creep** | Work only on spec'd requirements; non-goals list; reviewers reject unrequested features |
| F-12 | **Performance collapse at real data volumes** | NFR budgets in CI with synthetic data at production scale (millions of price-book rows) |
| F-13 | **Hidden coupling to a competitor's design** | Clean-room rules; deny-list check; no copying of screenshots/schemas; design from our specs only |
| F-14 | **Floating-point or rounding errors in money** | Lint ban on float in money paths; integer cents; rounding residual law |
| F-15 | **Unreviewed destructive migrations** | Migrations are additive; destructive changes need an ADR plus human approval; append-only tables are never altered destructively |

## 2. Rules for building agents

- **P-1 No invention.** If a spec does not answer a question that affects
  money, compliance, customer-visible text, or data retention, the agent
  stops that work item and adds the question to the spec's *Open
  Questions* section (with options + recommendation). Other questions: make
  the smallest reversible choice, record it in the spec's *Assumptions*
  section, and flag it in the PR.
- **P-2 Spec first.** No code without a spec section ID. Commit messages
  and PR bodies cite `REQ-<MODULE>-<n>` IDs.
- **P-3 Scenarios are frozen.** `docs/spec/scenarios/**` changes only via SME-approved PRs. The implementing agent may add *additional* tests but never edit or delete golden scenarios to make them pass.
- **P-4 Traceability.** Every requirement in a v1 spec must map to at
  least one golden scenario or test; CI generates the matrix and fails on
  gaps.
- **P-5 Design system only.** UI uses library components and tokens;
  each screen implements a screen spec ID.
- **P-6 Real contracts.** Integration code must pass the recorded contract tests against the sandbox before merge. Mocks are for unit tests only.
- **P-7 No model-authored legal text.**
- **P-8 Kernel first.** Any new invariant lands as a kernel law (Bend +
  TS reference + differential test) before features depend on it.
- **P-9 Same bus.** No feature may write state except through a catalogued
  command.
- **P-10 Evidence of done.** A PR is mergeable only with the Definition of Done (§3) evidence attached: scenario run output, screenshots for UI, perf numbers when budgets apply.
- **P-11 Independent review.** A different agent or a human reviews every PR against the spec, scenarios and AGENTS.md. Tier-3-adjacent code, accounting and security require human review.

## 3. Definition of Done (per work item)

- [ ] Requirement IDs implemented are listed; no unlisted behavior added.
- [ ] All golden scenarios for those requirements pass.
- [ ] Kernel laws and DB invariants hold (law tests, reconciliation checks).
- [ ] Cross-tenant and permission tests pass for new commands and reads.
- [ ] UI matches screen spec; visual snapshots updated and reviewed.
- [ ] Performance budgets met where applicable.
- [ ] Docs and doctrine updated in the same PR; doctrine check green.
- [ ] Open questions and assumptions recorded in the spec.
- [ ] Reviewer sign-off recorded.

## 4. Work packaging for agents

- Unit of work = one spec section (≈ 1–3 days of human-equivalent work), with
  its requirement IDs, scenarios, screen specs and commands listed in the
  task.
- The orchestrator assigns units only when their spec is **Signed**.
- Each unit ends with a STATUS ledger entry: what was done, the evidence, the open questions, and the next unit.
