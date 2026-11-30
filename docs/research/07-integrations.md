# R-07 — Integration Ecosystem

Status: research (descriptive). Counterparties named here are *integration
targets* (distributors, lenders, carriers, catalogs, standards bodies),
named only to describe interfaces. Per AGENTS.md, DMS vendors are never
named anywhere in this repository.

Every connector obeys AGENTS rule 6: versioned, replayable, idempotent,
reconcilable. See `docs/architecture/integrations.md`.

## 1. Parts distributors & price files

Typical counterparties (powersports/marine/OPE): Parts Unlimited / Drag
Specialties, Western Power Sports, Tucker, Turn 14, Automatic
Distributors, Land 'N' Sea / marine distributors, Stens / Rotary (OPE),
plus every OEM's dealer parts system.

Capabilities:
- **Price file ingestion:** CSV / fixed-width / XML over SFTP, HTTPS
  download, email attachment, or API; daily or monthly cadence; full vs.
  delta; fields: part #, description, cost, list, MAP, UOM, supersession,
  weight/dims, UPC, category, hazmat, status. 300–400+ vendor formats
  exist → a **declarative mapping DSL** per vendor format, versioned,
  with fixture-based tests (synthetic samples only).
- **Stock locator:** real-time availability by distributor warehouse
  (API). Cache with short TTL; show "as of" time.
- **Electronic ordering:** EDI (X12 850 PO, 855 ack, 856 ASN, 810 invoice)
  or REST APIs; drop-ship orders; tracking pull.
- **Invoices/ASNs** → staged receipts (agent-assisted matching).

## 2. Electronic parts catalogs (EPC) — "tag & transfer"

Catalog/microfiche providers and OEM portals publish exploded diagrams.
Staff select parts in the catalog and transfer a pick-list into an open
invoice/RO.

Integration patterns encountered:
- Clipboard/file drop (catalog writes a file; local agent watches).
- Local protocol / browser extension / custom URL scheme.
- Web postback (catalog POSTs selection to a registered endpoint).

Our design: a **local bridge** (same process as the hardware bridge,
R-09) plus a web postback endpoint; both normalize into a
`PartsSelection { vendor, part#, qty, description, source_catalog }` that
lands in the active document's staging tray. Never auto-commits.

## 3. Industry data standards

- **STAR (Standards for Technology in Automotive Retail):** published its
  Retail Automotive Domain Model in January 2026 (JSON/OpenAPI-aligned,
  incl. sales and service, with service migrated from XML to JSON; a
  February 2026 release added labor-operation workflows), alongside legacy
  STAR XML BODs. The model is accessible to non-members; contributing
  requires membership. **Doctrine:** align our external API entity naming
  and shapes with the STAR domain model where it covers our entities
  (customer, vehicle/unit, deal, RO, parts order), as an *adapter layer*;
  our internal model remains specialty-dealer-native (multi-serial
  packages, storage, rentals have no auto-retail analog). Evaluate STAR
  membership.
- **X12 EDI** for distributor ordering/invoicing.
- **NMEA / engine diagnostics** (marine) and OEM diagnostic tools — future
  telemetry ingestion into the RO.
- **VIN decoding:** NHTSA vPIC (public API) for 17-char VINs; HIN
  format validation (ISO 10087 / 33 CFR 181); OEM serial decoders are
  per-vendor.

## 4. Credit, compliance, lenders

- Credit bureau aggregators / compliance suites: soft & hard pulls,
  OFAC SDN screening, Red Flags, identity verification, synthetic fraud
  scores, adverse action / risk-based pricing notices (e.g. 700Credit).
- Lender networks / portals: RouteOne, Dealertrack, AppOne (strong in
  powersports/marine/RV), plus direct specialty lenders (Sheffield,
  Octane, Synchrony, marine/RV lenders, credit unions).
- Integration: credit app submission, decision callbacks, stipulation
  status, e-contracting, funding notices → CIT clearing.

## 5. F&I product providers

Rating (price lookup by unit/term/miles/hours), contract registration,
cancellation quotes, remittance reports. Many providers expose rating
APIs; some still use portals/PDF. Menu presentation can be native.

## 6. Payments

- Card-present EMV/NFC terminals: Stripe Terminal, Adyen, or specialty
  merchant processors supporting surcharge/dual pricing where legal.
- Card-not-present (payment links for remote RO approval/deposits).
- ACH (bank-to-bank) for large unit down payments; NACHA files for AP.
- Tokenization only — **we never store PANs** (PCI DSS scope reduction).
- Settlement reports → card clearing reconciliation.

## 7. Floorplan lenders

Commercial floorplan providers (bank and captive). Integration: floor
requests, unit-level balances, curtailment schedules, payoff requests,
audit lists, statements (often CSV/portal). Reconcile lender unit list ↔
our floored units daily.

## 8. OEM systems

Unit ordering, warranty claim submission, warranty registration, recall
lookup, incentive/rebate claims, OEM financial statement submission,
co-op advertising claims. Mostly portals; APIs where available. Agent-
assisted portal workflows must be Tier 2 with evidence capture.

## 9. Marketplaces & web

Unit syndication (vertical classifieds, social marketplaces, own
website), parts marketplaces and storefronts (see R-05). Lead ingestion
via email (ADF/XML lead format is the long-standing industry standard for
lead transmission) and APIs.

## 10. Communications

SMS/MMS (10DLC registration for A2P messaging in the US is mandatory;
brand + campaign registration), voice (telephony provider with call
recording consent rules — two-party-consent states), email (SPF/DKIM/
DMARC, CAN-SPAM unsubscribe), web chat.

## 11. Accounting / payroll / tax exports

Payroll providers (hours/commissions export), CPA exports (trial balance,
GL detail), optional external accounting sync for tenants that insist on
it (we remain system of record), sales tax APIs.

## 12. Integration architecture requirements (summary)

- Connector = versioned adapter with: config schema, auth (secret refs,
  never inline), mapping, rate limits, retry policy, idempotency key
  strategy, dead-letter queue, replay tool, reconciliation report.
- Inbound webhooks: signature verification, dedupe by provider event id,
  persist raw payload (encrypted, retention-limited) before processing.
- Outbound: outbox pattern from the same DB transaction as the command.
- Every integration exposes a health dashboard: last success, lag, error
  rate, unreconciled items.
