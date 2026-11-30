# D-FSM — Domain State Machines

Status: **normative** for the states listed; the kernel (`core/LAWS.bend`)
is the source of truth where it already encodes a machine. Proposed
extensions are marked *(proposed)* and tracked in `core/KERNEL_REVIEW.md`.

General rules:
- Transitions are commands; state is never set directly.
- Every transition records actor, time, command id, reason (for exits).
- "Backwards" moves that have accounting impact are explicit reversal
  commands, never state rewrites.

## 1. Serialized unit (kernel Law 3)

| From | To | Guard |
|---|---|---|
| OnOrder | InStock | received (serial verified) |
| InStock | Rigging | internal RO opened |
| InStock | Reserved | deal contracted or deposit taken |
| Rigging | InStock | internal RO closed |
| Rigging | Reserved | |
| Reserved | InStock | reservation released (deposit refunded/applied elsewhere) |
| Reserved | Sold | `payment_cleared` |
| Sold | Delivered | `payment_cleared` |

*(proposed)* additional states/transitions: `InTransit`, `Appraised →
InStock` (trade-in entry), `Consigned`, `RentalFleet`, `Demo/Loaner`,
`StopSaleHold`, `Wholesaled`, `WrittenOff`, `Sold → InStock` via
`UnwindDeal` reversal, and a refined guard `funding_secured` = cash cleared
OR (contract executed AND lender approval received) so financed deliveries
with Contracts-in-Transit are legal.

## 2. Repair order job

Estimate → Scheduled → CheckedIn → Diagnosing → AwaitingApproval →
(AwaitingParts ⇄ InProgress) → QC → ReadyForPickup → Invoiced → Closed.
Exits: Declined (from AwaitingApproval), Cancelled (before InProgress),
Void (before Invoiced, no postings). Guard: InProgress requires an
authorization covering the estimate amount; exceeding it returns the job to
AwaitingApproval. Invoiced requires 3C complete for warranty jobs and all
labor lines with tech assignment.

## 3. Deal

Quote → Desking → PendingCredit → Approved → Contracted → Delivered →
Funded → Posted. Exits: Lost (pre-contract), Rehash (Contracted →
Desking, voids contract version), Unwound (post-delivery reversal command).
Guards: Contracted requires OFAC clear for all buyers, Red-Flag review
complete, 8300 data complete if threshold reached. Delivered requires
unit `Sold` and no stop-sale. Posted requires balanced deal identity
(D-POST P-11).

## 4. Purchase order

Draft → Submitted → Acknowledged → PartiallyReceived → Received →
Invoiced → Closed; Cancelled from Draft/Submitted/Acknowledged (lines with
received qty cannot be cancelled, only returned).

## 5. Special order

Requested → DepositCollected? → OnPO → Ordered → Received → Notified →
Fulfilled → Closed; Cancelled; Abandoned (Notified + N days).

## 6. Warranty claim

Draft → PreAudited → Submitted → (Accepted | Rejected | ReturnedForInfo →
Draft) → Paid | ShortPaid → Reconciled. Rejected → Resubmitted (within
window) or WrittenOff.

## 7. Rental reservation

Quoted → Reserved → Confirmed → CheckedOut → CheckedIn → Closed;
CheckedIn → DamageClaim → Settled → Closed; Cancelled (fee policy);
NoShow.

## 8. Storage contract

Draft → Signed → Active (unit intake) → ReleasePending → Released →
Closed; Delinquent (from Active, blocks release; release of unpaid unit =
Tier 3 for agents, manager override for humans with audit).

## 9. Accounting period

Open → SoftClosed → Closed; SoftClosed → Open (Admin, audited);
Closed → reopen = Tier 3 (Admin only with dual control).

## 10. Consent (per subject × channel × purpose)

Unknown → Granted (evidence) → Revoked; Revoked → Granted only with new
evidence. Current state = fold of ledger events; never edited.
