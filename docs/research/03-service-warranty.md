# R-03 — Service Department & Warranty

Status: research (descriptive).

## 1. Repair Order (RO) lifecycle

```
Estimate ─┐
          ├→ Scheduled → CheckedIn → Diagnosing → AwaitingApproval
Appointment┘                                   │
                                               ├→ AwaitingParts ⇄ InProgress
                                               └→ InProgress → QC/TestRide → ReadyForPickup → Invoiced → Closed
Side exits: Declined (customer declines work; diag fee may still bill), Cancelled (pre-work), Void (admin, pre-posting only)
```

- Status is per **job**, rolled up to RO. An RO can be "ready" for job 1 and
  "awaiting parts" for job 3; the RO-level status is a derived summary.
- **Invoiced** is the accounting commitment (GL posting). **Closed** = paid
  / settled. Post-invoice changes = credit memo / re-invoice, never edits.
- Units on hold (customer-owned, on premises) are tracked with a bay/yard
  location and keys/tag ID — the dealer is a bailee.

## 2. RO structure

```
RO
 ├─ customer, unit (serial), meter-in/meter-out, promised date, writer, tag #
 ├─ authorizations (signed estimate amount, disclaimers, storage terms)
 ├─ Job 1 (payer: Customer)
 │    ├─ 3C: Complaint / Cause / Correction
 │    ├─ labor ops (op code, flat-rate hours, sold hours, rate, tech)
 │    ├─ parts lines (from stock, SO, or sublet)
 │    ├─ sublet lines (vendor, PO, cost, markup)
 │    └─ misc / shop supplies / hazmat fees
 ├─ Job 2 (payer: OEM Warranty — claim #, failure code, causal part)
 ├─ Job 3 (payer: Internal — target unit or expense account)
 └─ Job 4 (payer: Extended Service Contract / Insurance — deductible to customer)
```

Payer types: Customer, OEM Warranty, Extended Contract (third-party
administrator), Insurance, Internal (capitalize to unit / expense to dept),
Goodwill (dealer- or OEM-funded policy adjustment). A job can split
(e.g. warranty covers labor, customer pays deductible).

## 3. The 3 Cs

Mandatory structured fields per job:

- **Complaint** — the customer's words (verbatim; capture voice note).
- **Cause** — technician diagnosis (what failed and why).
- **Correction** — work performed.

Warranty auditors reject vague 3Cs. The system enforces: non-empty, minimum
detail, and for warranty jobs, consistency with failure code + causal part.

## 4. Labor, time clock, technician metrics

Two clocks per tech:
- **Attendance clock** (shift in/out, breaks) → payroll.
- **Job clock** (punch on/off a specific job) → actual hours.

Hours vocabulary:
- **Flat-rate / book hours**: from labor guide or OEM warranty labor time.
- **Sold / billed hours**: what the customer/OEM is charged.
- **Actual hours**: job clock time.
- **Available / clocked hours**: attendance time.

Metrics:
- Efficiency = flagged (flat-rate) hours ÷ actual job hours.
- Productivity = actual job hours ÷ attendance hours.
- Proficiency (overall) = flagged ÷ attendance.
- **ELR (Effective Labor Rate)** = total labor sales ÷ total billed hours,
  by payer type (warranty ELR usually lowest).
- Comebacks (rework within N days on same unit/op) — quality metric; rework
  ROs flagged and often not paid to tech.

Tech pay plans: hourly, flat-rate (paid per flagged hour), salary,
hybrid with efficiency bonus. Flag hours are the payroll basis for
flat-rate techs → accrue DR labor cost / CR 2150 Accrued Tech Payroll at RO
close.

Labor pricing: labor rate by payer type, by labor type (mechanical,
marine, diagnostic, fabrication), by skill level; menu/fixed-price ops
(e.g. "100-hr service, $X"); diagnostic minimums.

Shop supplies: % of labor (or parts), capped at $X, sometimes taxable;
hazmat/disposal fees per jurisdiction.

Sublet: outside vendor work (machine shop, upholstery, gelcoat/fiberglass,
canvas). Sublet PO, vendor invoice, markup to customer. Sublet cost at
close: DR 5450 Sublet COGS / CR 2000 or accrued.

## 5. Scheduling & capacity

- Bay/lift capacity, tech skills (marine certified, EFI, electrical),
  OEM certifications required for warranty work.
- Appointment types with default durations; drop-off vs. wait.
- Seasonal crunches (spring commissioning for boats, pre-season snow
  service, winterization in fall) — the scheduler needs queue + promised
  date management, not just a calendar.
- Pickup & delivery (trailer/truck) scheduling with driver, route, and
  liability check-in (photos, signature).

## 6. Customer communication

- Status notifications (checked in, estimate ready, awaiting approval,
  ready for pickup) — consent-gated.
- Remote approval: customer receives estimate link, approves/declines line
  by line, e-signature captured with IP/time → authorization record.
  Work above the authorized amount requires a new authorization (legal
  requirement in many states' auto-repair acts; good practice everywhere).
- Photo/video evidence attached to recommendations.
- Declined recommendations are stored and resurfaced (future marketing,
  consent-gated).
- Storage/abandonment notices: units left after completion accrue storage
  fees per signed terms; state mechanic's lien laws govern abandonment.

## 7. OEM warranty

**Coverage determination:**
- Warranty start = in-service / delivery date (registered with OEM at
  sale), not ship date. Used units carry remaining coverage if transferable.
- Use type: recreational vs. commercial/rental (different terms).
- Term by months and/or hours/miles; component-specific coverage
  (e.g. powertrain longer than base).
- Extended OEM protection plans vs. third-party service contracts.

**Claim build:**
- Labor operation codes + OEM labor times (claims over book time need
  justification).
- Failure code taxonomy (typically 2–3 levels: component group /
  component / failure mode) and causal part number.
- Mandatory evidence: serial plate photo, hour meter/odometer photo,
  failed part photo, sometimes diagnostic data or video.
- Parts reimbursed at OEM-defined rate (list, cost+%, or dealer net +
  handling), labor at the dealer's OEM-approved warranty labor rate.
- Sublet and freight per OEM policy.
- Prior approval / pre-authorization above thresholds.

**Parts retention & RGA:** failed parts held for 30–90+ days in a
warranty retention area, tagged with claim #; OEM may request return (RGA
with shipping label) or authorize scrap. Track location and disposition.

**Claim lifecycle:** Draft → Pre-audit → Submitted → Accepted / Rejected /
Returned for info → Adjusted (short-pay) → Paid (credit memo / remittance)
→ Reconciled. Resubmission window limits apply.

**Accounting:** At RO close: DR 1130 Warranty Receivable (claimed amount)
/ CR 4520 Warranty Sales; COGS and inventory relief as normal. At payment:
DR cash or OEM open-account / CR 1130. Short-pay delta: DR 6xxx Warranty
Policy/Write-off (or reverse portion of sales — tenant policy) / CR 1130.
Warranty receivable aging is a top cash-flow KPI.

Recalls / campaigns / service bulletins: tracked per serial; open campaigns
surfaced at check-in and before delivery.

## 8. Extended service contracts (third-party)

- Claim to administrator with authorization # before work; deductible
  billed to customer; administrator pays the rest. Similar receivable
  pattern (1135 Service Contract Receivable).

## 9. Mobile tech workflow

Offline-capable tech app: job list, punch on/off, 3C entry by voice,
photos/video, parts request (→ parts counter queue), inspection checklists
(multi-point), signature capture, VIN/HIN scan.

## 10. Agent opportunities (service)

| Agent | Tier | Description |
|---|---|---|
| Voice-to-RO assistant | 1 draft / 2 approve | Walkaround note + photos → 3C draft, op codes, parts lookup + stock check, estimate staged for writer approval. |
| "Is my unit ready?" desk | 1 | Answers status, ETA, books drop-offs; escalates disputes/pricing. |
| Warranty pre-auditor | 1 | Checks 3C vs. failure code, evidence completeness, labor vs. book, coverage window before submission. |
| Warranty submission | 2 | Submitting a claim to an OEM portal is consequential. |
| Declined-work follow-up | 1 | Consent-gated drafts. |
| Comeback detector | 1 | Flags same unit/op rework within N days. |
| Capacity planner | 1 | Suggests promised dates from bay/tech load. |
