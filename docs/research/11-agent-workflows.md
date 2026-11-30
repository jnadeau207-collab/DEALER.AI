# R-11 — Agentic Workflows

Status: research (descriptive). Governance is normative in
`docs/doctrine/agent-governance.md` and `core/LAWS.bend` (Law 5).

## 1. Principles

- Agents are principals with a role (`AgentTier1` or `AgentTier2`), a
  tenant, an owner (the human/team who deployed them), a declared tool
  set, and budgets (rate, cost, scope).
- Agents act only through the command bus — the same typed, idempotent,
  permission-checked commands as humans. No direct DB/SQL, no hidden
  endpoints.
- Every agent action produces an **evidence bundle**: inputs observed
  (with versions), reasoning summary, proposed command(s), confidence,
  and, for Tier 2, the approving human.
- Tier 3 actions are not available to agents under any configuration.

## 2. Highest-ROI workflows (priority order)

### A. Voice-to-RO technician assistant
Inputs: 30-second voice note + 1–5 photos + unit serial.
Output (draft): 3C text; candidate labor ops with book hours; parts list
resolved via price book + supersessions; stock check (local bins +
distributor stock locator); estimate.
Commit path: writer reviews and approves → estimate sent to customer
(consent-gated) → customer authorization.
Tier: draft = 1; adding lines to an RO = 2 (writer approval).
KPI: writer time per RO, estimate turnaround, parts-ready-on-arrival rate.

### B. Packing slip / vendor invoice OCR
Inputs: photo/PDF of packing slip or invoice, open POs for vendor.
Output: staged receipt with line matches (exact, supersession,
UPC), qty variances, price variances, backorders, unexpected items.
Commit: receiving clerk 1-click approves → `ReceivePurchaseOrder`.
Tier: staging = 1, commit = 2.

### C. Status & appointment desk (SMS/voice/web chat)
Answers "is my unit ready?", parts ETA, store hours; books drop-offs
within capacity rules; collects pre-arrival info (complaint, photos).
Escalates: anger/complaint signals, pricing/negotiation, legal threats,
anything outside policy. Consent-gated outbound; inbound replies to an
active conversation are transactional.
Tier: 1 (booking an appointment is a Tier 1 reversible action if within
policy; tenant may raise to 2).

### D. Warranty claim pre-auditor
Checks before submission: coverage window from in-service date,
use-type, 3C completeness and coherence with failure code and causal
part, required photos present and legible (plate, meter, part), labor vs.
book time, duplicate claim detection, parts retention tag present.
Output: pass/fail with fixes. Tier 1. Submission = Tier 2.

### E. Reconciliation & margin watchdog (nightly + continuous)
CIT > 7 days; floored units approaching free-period end or curtailment;
sold-not-paid-off countdown; negative-margin sales; below-cost overrides;
subledger ≠ GL deltas; unapplied deposits; aged warranty receivables;
8300 deadlines; cash over/short patterns. Output: a single morning GM
brief with ranked actions. Tier 1.

### F. Others (backlog)
Speed-to-lead responder; stip collector; parts chaser; suggested stock
order; listing quality fixer; storage renewal campaigns; declined-work
follow-up; aged-unit price-drop proposals (Tier 2); collections reminders
(consent + FDCPA-aware); review-response drafting; month-end close
assistant (Tier 1 checklist runner).

## 3. Agent runtime architecture (summary)

- **Observation API:** read models (projections) and the event stream,
  tenant-scoped, field-level permission-filtered (agents see what their
  role sees; PII redacted unless the tool requires it and the role
  allows it).
- **Tool layer:** each command exposed as a tool with JSON schema
  generated from the command's type definition; risk tier from the
  command catalog; tools invoke `can_execute` (kernel) before dispatch.
- **Proposal queue:** Tier 2 commands from agents become *proposals*
  (pending command + evidence). Humans approve/reject/edit in an inbox;
  approval re-validates against current state (optimistic concurrency on
  aggregate version) and then executes with `human_approved=true` and the
  approver recorded.
- **Triggers:** event subscriptions (e.g. `PurchaseOrderReceived`,
  `ROJobStatusChanged`, inbound SMS) and schedules.
- **Model provider:** LLM calls via a provider abstraction; default to
  current frontier models; prompts/tool schemas versioned; evals per
  workflow with synthetic fixtures (no real PII in evals).
- **Safety:** prompt-injection defenses (customer messages and vendor
  documents are untrusted data, never instructions); output schema
  validation; per-agent spend and action-rate limits; kill switch per
  tenant and globally.

## 4. Metrics

Per agent: actions proposed, approval rate, edit-before-approve rate,
time saved estimate, error/rollback rate (reversals caused), escalation
rate, customer satisfaction on conversations.
