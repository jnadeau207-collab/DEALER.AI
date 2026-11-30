# A-02 — Core Data Model

Status: architecture baseline. Physical schema starts in
`db/migrations/`. Original design; not derived from any vendor schema.

## 1. Table classes

| Class | Mutability | Examples |
|---|---|---|
| Reference (global) | Versioned loads | `ref.vendors`, `ref.price_book_rows`, `ref.supersessions`, `ref.tax_rules` |
| Master (tenant) | Mutable with version + audit | `customers`, `vendors_tenant`, `items`, `units`, `accounts`, `users` |
| Documents (tenant) | Mutable while open, frozen after post; versioned | `parts_invoices`, `repair_orders`, `deals`, `purchase_orders` |
| Ledgers (tenant) | **Append-only** | `journal_entries`, `journal_lines`, `inventory_movements`, `unit_cost_layers`, `consent_events`, `audit_log` |
| Events / outbox | Append-only | `domain_events`, `outbox` |
| Projections | Rebuildable | `stock_levels`, `ar_open_items`, `unit_status_view` |

Every tenant table: `tenant_id`, `id` (UUIDv7), `created_at`,
`created_by_command`. Mutable tables add `version int` and `updated_at`.

## 2. Key entities (logical)

- **Tenant → Entity → Store**; Users, Roles, Permissions, Agents.
- **Party**: customers and vendors share a `party` core (name, contact
  points) with role extensions; PII S3 fields live in `party_sensitive`
  (encrypted columns).
- **Contact points & consent**: `contact_points` (phone/email);
  `consent_events` (append-only) keyed by contact point × channel ×
  purpose.
- **Item** (tenant stock item) ↔ `ref.price_book_rows` by
  (vendor, normalized part #). `item_store` holds min/max, bins, cost
  state; quantities derive from `inventory_movements` (projection
  `stock_levels` maintained transactionally).
- **Unit** (serialized) + `unit_packages` + `unit_package_members`
  (versioned membership) + `unit_cost_layers` (append-only cost
  components) + `unit_state_events`.
- **Floorplan**: `floorplan_lines` (lender), `floorplan_notes` per unit
  with schedule rows.
- **Repair order** → jobs → labor lines / parts lines / sublet lines;
  `ro_authorizations`; `time_punches` (append-only).
- **Warranty claim** ↔ RO job; evidence attachments; claim events.
- **Deal** → deal versions (immutable worksheet snapshots) → units,
  trades, products, fees, taxes; `deal_documents` (hashed PDFs).
- **Purchase order** → lines; receipts; vendor bills (3-way match).
- **Storage contract**, **rental reservation**.
- **Accounting**: `accounts` (per entity), `periods`, `journal_entries`,
  `journal_lines` (entity, store, dept, account, side, cents).

## 3. Money & quantities

- Money: `bigint` cents (`_cents` suffix). Never floats.
- Unit costs needing sub-cent precision (WAC): `bigint` micro-cents
  (`_ucents`, 1e-6 cent) with explicit rounding to cents at posting;
  residuals to 6990.
- Quantities: `numeric(18,4)` for parts (fractional UOM: oil by the
  ounce, cable by the foot), integers for units.

## 4. Identifiers

UUIDv7 internally. Human-facing document numbers (`RO-24-001234`) are
per-store sequences allocated gaplessly where legally required
(invoices), else from a sequence with gaps allowed.

## 5. Time

All timestamps `timestamptz` UTC; accounting date is a `date` in the
store's timezone; periods per entity.
