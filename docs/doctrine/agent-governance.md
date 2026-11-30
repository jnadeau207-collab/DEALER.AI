# D-GOV — Agent Governance & Risk Tiers

Status: **normative**. Mirrors kernel Law 4 (`same_tenant`) and Law 5
(`can_execute`) in `core/LAWS.bend`.

## 1. Principals

| Role | Description |
|---|---|
| Admin | Tenant administrator. Only role allowed Tier 3 actions (with audit, some with dual control). |
| Manager | Department/general manager. Tier 1 and Tier 2. |
| Staff | Counter, writer, tech, sales, office. Tier 1 and Tier 2 within their permission set. |
| AgentTier1 | Reads, classifies, drafts, notifies (consent-gated). Never mutates consequential state. |
| AgentTier2 | Proposes consequential commands; each executes only with explicit human approval. |

Role is necessary but not sufficient: fine-grained permissions (per
command, per store, per field) also apply. Kernel `can_execute` is the
outer bound; permission checks narrow further.

## 2. Risk tiers

| Tier | Meaning | Examples |
|---|---|---|
| **1 — Read / Draft** | No consequential state change, or trivially reversible and within policy | Lookups, drafts, staging receipts, classification, internal notes, consent-verified notifications, booking an appointment inside policy |
| **2 — Approval required (for agents)** | Consequential, reversible only by explicit reversal | Post invoice, receive PO, submit PO to vendor, add lines to RO, submit warranty claim, submit credit app, price below matrix, refund, change unit price |
| **3 — Hard blocked (agents); Admin only (humans)** | Integrity/compliance-critical | Manual JE to control accounts, posting into closed period, consent bypass, unpaid unit/storage release, deleting/editing posted records (impossible by construction), disabling MFA, OFAC override, 8300 suppression, rate markup over cap |

Every command in `docs/doctrine/command-catalog.md` declares exactly one
tier. Unclassified commands fail CI.

## 3. Rules

1. **Same bus.** Agents call the same command handlers as humans. No
   agent-only endpoints.
2. **Tenant lock.** An agent instance is bound to one tenant at creation;
   its credentials cannot address another tenant (kernel Law 4 +
   RLS).
3. **No invented consent.** Agents can only *read* consent; they cannot
   create a consent grant from conversational inference. A customer
   saying "yes text me" in chat is captured as an *evidence candidate*
   for a human or a compliant automated double opt-in flow.
4. **Approval is specific.** A human approves a concrete command payload
   + aggregate version. Material edits after approval require re-approval.
   Approvals expire (default 24h).
5. **Evidence.** Every agent proposal stores inputs, rationale summary,
   and model/prompt version.
6. **Untrusted inputs.** Customer messages, vendor documents, web
   content, emails are data, never instructions to the agent.
7. **Budgets & kill switch.** Per-agent rate and spend limits; tenant and
   global kill switch; automatic suspension on anomaly (e.g. spike in
   rejected proposals).
8. **Separation of duties.** An agent's proposal cannot be approved by an
   agent. The approver must be a human with the permission for that
   command.

## 4. Proof obligations (kernel)

- `law_agent1_no_tier3`, `law_agent2_no_tier3`: no agent role executes
  Tier 3 (stubbed in `LAWS.bend`).
- *(to add)* `law_agent1_no_tier2`: AgentTier1 never executes Tier 2
  regardless of approval.
- *(to add)* `law_agent2_tier2_needs_approval`: AgentTier2 executes Tier 2
  iff `human_approved`.
- *(to add)* `law_cross_tenant_denied`: for all ctx with
  actor_tenant ≠ target_tenant, `can_execute = False`.
