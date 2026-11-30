# R-08 — Compliance, Legal & Security (US focus, 2026)

Status: research (descriptive). **Not legal advice.** Each item must be
validated by counsel before it is encoded as a product guarantee. Dates
reflect public sources as of late 2026; re-verify before release.

## 1. FTC Safeguards Rule (16 CFR Part 314, GLBA)

Dealers that arrange financing/leasing are "financial institutions" under
GLBA and subject to the FTC Safeguards Rule.

Required program elements (dealer obligations; product must enable them):
- Qualified Individual designated; written risk assessment; written
  information security program; annual report to board/owner.
- Access controls (least privilege), data inventory, **encryption of
  customer information in transit and at rest**, secure development
  practices, **MFA for any individual accessing information systems**,
  secure disposal (no later than 2 years after last use unless needed),
  change management, **activity logging/monitoring of authorized users**,
  annual penetration testing + vulnerability assessment at least every
  six months, staff training, service provider oversight, incident
  response plan.
- **Notification event** (effective May 13, 2024): unauthorized
  acquisition of unencrypted customer information of **≥ 500 consumers**
  → notify the FTC as soon as possible and **no later than 30 days after
  discovery** (discovery = known to any employee/officer/agent other than
  the perpetrator). Content: contact info, information types, date range,
  number affected, description. Law-enforcement delay possible.
- Scope: "customer information" includes driver's licenses, insurance
  cards, payment details, and documents collected at parts/service
  counters, not only F&I applications.

Product implications:
- MFA mandatory for all human users; no opt-out per tenant.
- Field-level encryption for SSN, DL#, DOB, bank/account numbers, credit
  app data; envelope encryption with per-tenant keys (KMS).
- Immutable access log for every read of sensitive fields (who, what,
  when, why/purpose).
- Retention & disposal policies per data class with automated purge jobs
  (respecting legal holds and record-retention requirements that
  conflict, e.g. Form 8300 5-year retention).
- Incident response tooling: ability to scope "which customers' records
  did principal X access between T1 and T2" in minutes.
- Service provider due-diligence package (SOC 2 Type II target, pen test
  summaries) — we are the dealer's service provider.

## 2. IRS Form 8300 / cash reporting (26 USC 6050I; 31 USC 5331)

- Trigger: receipt of **more than $10,000 in cash** in one transaction or
  related transactions (within 24 hours, or known/should-know related
  within 12 months).
- "Cash" includes currency, and for **designated reporting transactions**
  (retail sale of consumer durables such as vehicles/boats), cashier's
  checks, bank drafts, traveler's checks, and money orders with face
  amount ≤ $10,000.
- File within **15 days** of the triggering receipt; e-filing via FinCEN
  BSA E-Filing is mandatory for filers required to e-file other
  information returns (10+ returns threshold since 2024); voluntary
  otherwise.
- Written statement to each named person by **January 31** of the
  following year.
- Retain copies **5 years**.
- Suspicious transactions may be reported (box "suspicious") even below
  threshold; **structuring** (splitting to evade) is a crime — staff must
  not advise customers on how to avoid reporting. Suspicious-flagged
  filings must not be disclosed to the customer.

Product implications:
- Cash tender classification at the instrument level (currency vs.
  cashier's check ≤ $10k vs. > $10k vs. personal check).
- Per-customer rolling 12-month aggregation of reportable cash, across
  stores and entities in the tenant; related-party linking (co-buyers).
- Hard gate: deal/invoice cannot finalize past the threshold without
  required 8300 fields (TIN, ID type/number, DOB, occupation, address).
- Filing queue with 15-day countdown; annual customer statement
  generation; confidential "suspicious" flag visible only to compliance
  role.

## 3. OFAC & Red Flags

- **OFAC:** screen buyers/co-buyers (and ideally all customers in a
  financed or large-cash transaction) against the SDN and consolidated
  sanctions lists; fuzzy matching with documented disposition of
  potential hits; block funding on unresolved true/possible match.
  Re-screen on list updates for open deals.
- **Red Flags Rule (16 CFR 681):** identity theft prevention program —
  detect address discrepancies, ID inconsistencies, fraud alerts on
  credit reports; record red flags and resolution in the deal jacket.
- **Address discrepancy** notices from credit bureaus must be reconciled.

## 4. TCPA and messaging consent

- Autodialed/prerecorded calls and texts to wireless numbers require
  prior express consent; **marketing** messages require prior express
  **written** consent (E-SIGN-compliant).
- The FCC's 2024 consent revocation order: consumers may revoke consent
  **by any reasonable means**; common keywords (STOP, QUIT, END, REVOKE,
  OPT OUT, CANCEL, UNSUBSCRIBE) are per se revocation; revocations must be
  honored within 10 business days; one confirmation text allowed. The
  "revoke-all" portion (revocation in response to one message type
  applies to all types) has been delayed — most recently to **January 31,
  2027** — and further FCC amendments (allowing callers to designate an
  exclusive revocation means and modifying revoke-all) have been reported
  as adopted, with effectiveness tied to Federal Register publication
  (verify current status in CG Docket 02-278). **Status is in flux;
  design for the strictest interpretation** (a revocation applies to all
  message types by default; tenant cannot weaken below the legal floor).
- The 2023 "one-to-one consent" lead-generator rule was vacated (11th Cir.,
  January 2025); we still record consent per-seller as best practice.
- Quiet hours (8am–9pm recipient local time federal; several states are
  stricter, e.g. state "mini-TCPA" laws with tighter hours and frequency
  caps), DNC (national + internal), reassigned numbers database checks.
- 10DLC carrier registration for A2P SMS.

Product implications (kernel-level):
- **Consent ledger** (append-only): subject (phone/email), channel,
  purpose (transactional/informational vs. marketing), source (form URL,
  paper, verbal-recorded), exact disclosure text version, timestamp, IP/
  device, evidence artifact; revocations as events. Current consent state
  is a fold over the ledger.
- Every outbound message command must present a consent proof resolved
  from the ledger at send time; **agents are hard-blocked (Tier 3) from
  sending without verified active consent** — no override path for
  agents, manager override for humans only for *transactional* messages
  where law permits, logged.
- Quiet hours computed from recipient's area code/timezone + state law
  table.

## 5. CAN-SPAM, state privacy laws

- Email: unsubscribe honored within 10 business days, physical address,
  no deceptive headers.
- State comprehensive privacy laws (CA CCPA/CPRA and ~20 others):
  GLBA-covered data is often exempt at the data level, but service/parts/
  marketing data is not → support access/deletion/correction requests,
  opt-out of sale/sharing, sensitive data handling, privacy notices.
  Deletion must respect legal retention (ledger entries cannot be
  deleted; PII in them can be crypto-shredded/pseudonymized where law
  permits — design decision: keep PII in separate tables keyed by
  surrogate ids so ledgers carry no direct PII).

## 6. Consumer finance & sales practice rules

- Truth in Lending / Reg Z (disclosures on RISC), Equal Credit
  Opportunity Act / Reg B (adverse action, no discrimination; dealer
  markup monitoring), FCRA (permissible purpose for credit pulls; risk-
  based pricing notices), Holder Rule (FTC; RISC clause), state
  installment sales acts (doc fee caps, rate caps).
- FTC **CARS Rule** was vacated by the 5th Circuit (January 2025) on
  procedural grounds; however, the underlying principles (no misleading
  pricing, add-on product consent, offering price disclosure) are still
  enforced via the FTC Act Section 5 and state UDAP laws. Design for
  transparent menus with recorded consent per add-on.
- Odometer disclosure (49 CFR 580; electronic disclosure permitted in
  states that adopted it), Used Car Rule Buyers Guide (cars/light trucks).
- E-SIGN/UETA for electronic signatures and records.

## 7. Payments security

- PCI DSS v4.x: avoid cardholder data in scope — terminals with P2PE and
  tokenization; never log/store PAN/CVV.
- NACHA rules for ACH (account validation for WEB debits).

## 8. Record retention (initial matrix — validate with counsel)

| Record | Minimum retention (typical) |
|---|---|
| GL / accounting records | 7 years |
| Deal jackets / RISC copies | 5–7 years (state-dependent) |
| Form 8300 | 5 years |
| Credit apps / adverse action | 25 months (ECOA) min; longer by policy |
| Odometer disclosures | 5 years |
| Consent ledger | Life of relationship + 5 years (statute of limitations buffer) |
| Payroll | 4 years (IRS) / 3 years (FLSA) |
| Access/audit logs | ≥ 1 year hot, longer cold |

## 9. Security architecture commitments

- Tenant isolation: Postgres RLS on every tenant table with
  `tenant_id` from a session GUC set by the shell, plus application-level
  checks and kernel `same_tenant`; separate encryption keys per tenant.
- MFA (TOTP/WebAuthn passkeys), SSO for larger groups, device
  trust for shop-floor shared terminals (PIN switch-user on top of a
  device session).
- Least-privilege roles + field-level permissions (cost visibility, PII).
- Immutable audit log (append-only, hash-chained per tenant).
- Secrets in KMS/secret manager; no secrets in repo (CI check).
- SOC 2 Type II as the go-to-market security credential; annual pen
  test; bug bounty later.
- Data residency: US (Canada option for CA dealers — PIPEDA).

## 10. Canada note

Canadian dealers (natural market for snow/marine): PIPEDA/Quebec Law 25
privacy, CASL (anti-spam: express consent regime stricter than CAN-SPAM),
GST/HST/PST/QST tax matrix, FINTRAC reporting (large cash ≥ CAD $10,000)
instead of 8300. Plan as a jurisdiction pack, not a fork.
