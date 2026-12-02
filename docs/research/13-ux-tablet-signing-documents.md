# R-13 — UX: Tablet Selling, Customer-Facing Mode, Signing & Documents

Status: research (descriptive). Feeds definition deliverables D-03 (UX) and
D-05 (documents & signatures). **Legal points require counsel sign-off
(G-G1..G-G3).**

## 1. Surfaces and who holds the device

| Surface | Device | Operator | Customer sees it? |
|---|---|---|---|
| Parts counter | Desktop + scanner + customer display (optional pole/tablet) | Counter staff | Customer display only (lines, totals, signature, tip-free) |
| Service drive check-in | Tablet (rugged case) | Service writer | Yes — walkaround, concerns, estimate, signature |
| Tech bay | Phone/tablet | Technician | No |
| Showroom / lot | Tablet | Salesperson | Yes — unit presentation, trade photos, quote, credit app |
| Desk / manager | Desktop | Sales manager | No |
| F&I office | Desktop (staff) + tablet or tabletop display (customer) | F&I manager | Yes — menu, disclosures, documents, signing |
| Delivery | Tablet | Delivery coordinator | Yes — checklist, orientation, we-owe signature |
| Remote | Customer's own phone (link) | Customer | Yes — approvals, credit app, deposits, e-sign, status |

## 2. Customer-facing mode (CFM) — first-class requirement

When a staff tablet is handed to a customer:
- **Locked context:** only the current deal/RO document set is reachable;
  no navigation, no search, no other customers' data. Exiting requires the
  staff PIN/biometric. (OS-level guided-access/kiosk supported but not
  relied upon.)
- **Data minimization:** staff-only fields (cost, gross, reserve, notes,
  other quotes) are never rendered in CFM — enforced by a separate
  view-model allowlist, not CSS hiding.
- **Customer self-entry of S3 PII** (SSN, DOB, income) on CFM or on the
  customer's own device, so staff never type or see it in full (reduces
  Safeguards exposure).
- **Readable presentation:** large type, plain language, step indicator,
  "review before sign" pages, multilingual (EN/ES/FR-CA at minimum),
  accessible (WCAG 2.2 AA, screen reader on own device).
- **Dual-screen option:** staff desktop drives, customer screen mirrors
  only the customer view-model (F&I tabletop pattern).

## 3. Sales on a tablet (showroom/lot)

1. Customer lookup/creation with **driver's license scan** (PDF417 barcode
   per AAMVA card design standard → name/address/DOB/DL#; DL# is S3).
2. Unit walkaround presentation (photos, specs, price, accessories,
   payment estimates with required disclosures — "estimate" labeling and
   APR assumptions; advertised-payment rules).
3. Trade appraisal: guided photo set, VIN/HIN scan, meter photo,
   condition checklist, recon estimate → appraisal request to manager.
4. Quote/worksheet presentation (customer view-model) with good/better/best
   options; customer can sign an "intent to purchase"/deposit authorization.
5. Credit application (customer self-entry; consent to credit pull with
   FCRA-compliant disclosure; joint applicant flow; ID verification).
6. Deposit capture (card-present terminal or tap-to-pay; refundability
   terms shown).

## 4. F&I and signing ceremony

- **Menu:** every product offered with price and payment impact; customer
  acceptance/decline per product recorded with timestamp (menu record is a
  compliance artifact).
- **Disclosures before signature:** privacy notice, risk-based pricing or
  credit score disclosure, arbitration (if used), add-on product
  disclosures, ESIGN consumer consent to electronic records.
- **ESIGN/UETA requirements for electronic records with consumers:**
  affirmative consent after disclosure of right to paper copy, how to
  withdraw consent, hardware/software requirements, and demonstration that
  the consumer can access the electronic format. Store the consent record.
- **Financed contracts (RISC):** for lender-purchased paper, eContracting
  runs through the lender network: the **authoritative copy** is created and
  vaulted by the network; transfer of ownership to the finance source is a
  vault operation. We: populate the contract data, launch the signing
  ceremony (or hand off), receive status/callbacks, store the customer's
  copy. Dealers must provide a review copy and a signed copy to the customer.
  We must not create our own "authoritative copy" for transferable records
  unless we build a compliant eVault (not planned).
- **Non-financed documents** (buyer's order, bill of sale, we-owe,
  service authorizations, storage/rental agreements, waivers): our own
  e-sign engine — click-to-sign or drawn signature; per-signature evidence
  (signer identity method, IP/device, timestamp, document hash before and
  after, page/field placement); final document sealed (PDF with
  certification signature + audit certificate page); tamper-evident hash
  chain stored.
- **Wet-ink fallback** always available: print packet with barcodes per
  page so scanned signed pages auto-file to the jacket.

## 5. DMV / title / odometer reality (state-by-state)

- Federal odometer disclosure (49 CFR 580) permits electronic disclosures
  only in jurisdictions/processes meeting the federal requirements;
  **states vary**: some eliminated wet signatures on titling documents
  (e.g., a 2026 bulletin accepts e-signed odometer disclosures with
  identity assurance level 2), some require a compliant digital-signature
  platform and the dealer to hold the physical title/MCO, some allow
  e-signatures only by licensed dealers, some require secure paper for
  odometer forms, some require audit trails per title application, some
  require IAL2 identity proofing.
- Many off-road units (ATVs, snowmobiles, some boats) are registered with
  non-DMV agencies (natural resources/fish & wildlife) with their own forms.
- → **D-05 must produce a per-launch-state matrix**: each form, its
  authority, e-sign allowed (Y/N/conditions), identity assurance required,
  wet-ink/secure-paper requirement, submission path (electronic
  registration provider vs. counter), retention.

## 6. Service drive on a tablet

Check-in: scan VIN/HIN/tag → unit history and open campaigns → walkaround
photos/video (damage pre-existing record) → customer concerns (voice
capture → text, original audio retained) → menu/maintenance
recommendations → estimate → **authorization signature** (amount
authorized, diagnostic fee terms, storage/abandonment terms, lien notice
per state, contact consent capture with exact disclosure text) → tag/key
label print → promised time.
Approvals mid-RO: remote link with line-item approve/decline, photo/video
evidence, re-authorization when exceeding prior authorized amount.
Pickup: invoice review, payment, signature, walk-through of work, declined
work reminder consent.

## 7. Documents platform requirements

- **Template engine:** versioned templates (HTML → PDF), field mapping from
  deal/RO view-models, conditional sections, multi-language, jurisdiction
  packs. Overlay mode for fixed government PDFs (field coordinates).
- **Forms inventory sourcing:** government forms from the issuing agency;
  legal forms (RISC, arbitration, waivers) from counsel or form vendors
  under license — **never agent-authored legal text** (AGENT_BUILD_PROTOCOL
  rule).
- **Immutability:** generated documents hashed and stored immutably,
  linked to the exact deal/RO version.
- **Delivery:** customer copies via email/SMS link (consent-aware:
  transactional), portal download, print.
- **Retention & legal hold** per R-08 matrix.
- **Printing:** laser (packets), thermal (labels), receipt; print preview
  identical to PDF; duplex/collation for packets; barcode cover sheets.

## 8. Design system & UI baseline (to be specified in D-03)

- Density modes: *counter* (dense, keyboard), *touch* (tablet, 44px
  targets), *customer* (large, sparse).
- Component library with states (loading, empty, error, disabled,
  read-only, permission-hidden), tokens for color/space/type, dark/high-
  contrast themes.
- Patterns: master-detail, command palette, inline line-item grid with
  keyboard editing, staging tray (agent proposals and EPC transfers),
  approval inbox, timeline (unit/customer/RO history), money inputs
  (integer cents, never float), date/period pickers aware of open periods.
- Every screen spec lists: purpose, persona, entry points, data shown,
  actions (→ command IDs), permissions, empty/error states, keyboard map,
  responsive behavior, CFM variant (if any), print output (if any).
