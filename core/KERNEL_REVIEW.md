# Kernel Review — `LAWS.bend` v0

Review of the initial laws against the research corpus (`docs/research/`).
Nothing here modifies `LAWS.bend` yet; each item becomes a kernel change
with proof obligations. Status column tracks resolution.

## Toolchain status

- `bend` is **not installed** in the current dev container; `bend check
  LAWS.bend` (AGENTS §4.1) has not been run. The syntax has not been
  validated against the Bend 2 release. **K-00** below.

| ID | Area | Finding | Proposed change | Status |
|---|---|---|---|---|
| K-00 | Tooling | No pinned Bend 2 toolchain; no CI job runs `bend check`. | Pin Bend 2 version in `core/TOOLCHAIN`, add CI job; fix any syntax drift. Until then CI runs the doctrine check and TS reference tests only. | open |
| K-01 | Law 1 | `is_balanced` accepts an empty entry (0 = 0) and zero-amount lines. | Add `well_formed(entry)`: lines non-empty, every `cents > 0`, ≥ 1 debit and ≥ 1 credit, all lines same entity; `ValidJournal` requires both. | open |
| K-02 | Law 1 | No account constraints (control accounts, active accounts). | Add `JournalLine` account class and `posting_source`; law: control-account lines require `source == owner(account)`. Manual JE to control = Tier 3. | open |
| K-03 | Law 2 | Reversal law defined but no proof that `reverse_entry` is balanced iff the original is, nor that it's an involution on lines. | Prove `is_balanced(e) → is_balanced(reverse_entry(e,k))`, `reverse_lines(reverse_lines(ls)) == ls`, and that tenant is preserved. | open |
| K-04 | Law 2 | Immutability is not expressible as a pure function law; it lives in the shell/DB. | Document as a shell obligation enforced by DB triggers + grants (implemented in `db/migrations/0001`). | addressed in DB |
| K-05 | Law 3 | `payment_cleared` gate on `Reserved → Sold` and `Sold → Delivered` forbids financed deliveries with Contracts in Transit — the normal path for most financed deals. | Replace guard with `funding_secured` = cash cleared OR (contract executed AND lender approval). Keep floorplan payoff tracking (SOT) as a separate obligation. | open — needs product decision |
| K-06 | Law 3 | No entry path for trade-ins / auction / consignment (only `OnOrder → InStock`). | Add `Appraised`, `InTransit`, `Consigned`; allow `Appraised → InStock` on deal posting. | open |
| K-07 | Law 3 | No unwind path; `Sold → InStock` is impossible, but deals do unwind. | Model `UnwindDeal` as an explicit reversal transition with accounting reversal; never a silent state rewrite. | open |
| K-08 | Law 3 | Missing classes: rental fleet, demo/loaner, stop-sale hold, wholesaled, written off. | Separate *class* (new/used/rental/demo/consignment) from *lifecycle state*; add hold flags that block `Delivered`. | open |
| K-09 | Law 5 | `Staff × Tier2ApprovalRequired → True`: acceptable (human execution is the approval), but fine-grained permission must still apply. | Document that `can_execute` is an upper bound; permission set narrows. Consider separating `Tier2` for humans into "requires manager" variants. | documented in D-GOV |
| K-10 | Law 5 | Proof obligations cover only Tier 3; Tier1-agent-on-Tier2 and cross-tenant are unproven. | Add `law_agent1_no_tier2`, `law_agent2_tier2_iff_approved`, `law_cross_tenant_denied`. | open |
| K-11 | Law 5 | `human_approved: Bool` cannot distinguish *who* approved; an agent-approved proposal would satisfy it if the shell is buggy. | Make approval a typed record `Approval(approver_role, payload_hash)`; law: approver_role ∉ {AgentTier1, AgentTier2}. | open |
| K-12 | Types | `tenant_id`/`account_id`/`idempotency_key` as `Nat` — fine for the kernel if the shell maps UUIDs → opaque ids. | Specify the mapping in `CONTRACT.md`. | open |
| K-13 | Missing laws | Subledger == GL; WAC math; consent gate; period gate. | Add `posting_period_open`, `consent_active(ledger, channel, purpose, t)`, WAC recompute with rounding residual law (Σ residual within bound). | open |

## Proof plan (order)

1. K-01, K-03 (accounting core) — prerequisite for Tranche 1.
2. K-10, K-11 (governance) — prerequisite for any agent execution.
3. K-05 – K-08 (unit FSM v1) — prerequisite for Tranche 3 (units/deals).
4. K-13 laws as their domains land.
