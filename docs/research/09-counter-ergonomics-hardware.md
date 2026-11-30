# R-09 — Counter Ergonomics & Shop Hardware

Status: research (descriptive).

## 1. Performance budgets (normative targets)

| Interaction | Budget (p95) |
|---|---|
| Keystroke → visible response | < 50 ms (local) |
| Part lookup (exact/prefix/fuzzy) | < 100 ms |
| Add line to invoice incl. price + tax recompute | < 150 ms |
| Tender → receipt printing starts | < 1 s |
| Walk-in part sale end-to-end (scan, price, tax, tender, print) | < 7 s of human time |
| RO open from tag scan | < 300 ms |

Implications: local-first UI state, optimistic updates with server
confirmation, local search index of hot data (price book subsets, stock,
customers) synced incrementally; server commands are authoritative.

## 2. Keyboard-first UX

- Global command palette (`Ctrl/Cmd+K`) + function-key map for counter:
  F2 lookup, F3 customer, F4 add part, F5 special order, F8 hold/park,
  F9 quote, F12 tender/print (exact map is our own design; to be
  validated in usability tests).
- Every action reachable without a mouse; visible focus; type-ahead in
  all pickers; Enter commits, Esc backs out without data loss.
- "Park" multiple in-progress tickets per terminal (busy counters juggle
  3–4 customers).
- Scanner input recognized anywhere (scan wedge detection by inter-key
  timing) and routed to the right field: part UPC → add line; VIN/HIN →
  unit lookup; RO traveler barcode → open RO; customer card → customer.

## 3. Hardware bridge (local agent)

A small signed local service (Windows first, macOS second) that the
browser app talks to over a localhost WebSocket with mutual pairing:

| Device | Protocol | Notes |
|---|---|---|
| 1D/2D barcode scanners | HID keyboard wedge, or serial/USB-COM | Wedge works without bridge; bridge enables configured prefixes/suffixes. |
| Thermal label printers | ZPL / EPL / DPL via raw TCP 9100 or USB | Bin labels, SO labels, unit tags, shipping 4×6. |
| Receipt printers | ESC/POS (USB/network) | Logo, QR for e-receipt. |
| Cash drawers | Kick via receipt printer RJ11/12 port (ESC/POS pulse) | Open only on cash/check tender or manager no-sale (audited). |
| Payment terminals | Processor SDK / cloud-terminal API | Prefer cloud-paired terminals (no local driver). |
| Signature pads | Vendor SDK or tablet as signature surface | Prefer tablet/phone-based capture for fewer drivers. |
| Laser/page printers | OS print (PDF) | Deal docs, ROs. |
| Scales | Serial | Bulk items/shipping weight. |
| EPC catalogs | File watch / local URL scheme | See R-07 tag & transfer. |

Web-only fallbacks: WebUSB/WebHID/Web Serial where supported (Chromium),
browser print dialog for PDFs, cloud-paired payment terminals — so a store
can operate without the bridge in degraded mode.

## 4. Mobile / PWA (offline-capable)

Technician app: job list, punch on/off, 3C voice capture (speech-to-text
on device or server), photos/video, parts requests, inspections,
signature. Offline queue of commands with idempotency keys; conflict
policy: commands are intents validated on sync, never blind state
overwrites.

Lot/yard app: VIN/HIN scan (camera barcode + OCR of plates), unit check-in,
photo sets, location updates (lot/row/rack), cycle counts with camera
scanning, storage intake.

Offline scope must be explicit per command (e.g. "record count line" is
offline-safe; "post count variance" is not).

## 5. Shared terminals

Counter PCs are shared. Pattern: device session (MFA'd, long-lived,
store-bound) + fast user switching by PIN/badge (short), with
re-auth for sensitive actions (PII reveal, overrides, refunds). Every
command records both device and user.

## 6. Accessibility & environment

High-contrast mode (bright shop lighting, glare), large touch targets for
gloved hands on tablets, WCAG 2.2 AA baseline.
