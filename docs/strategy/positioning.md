# Market Positioning

Status: strategy. Per AGENTS.md, no incumbent vendor is named; the
incumbent class is described generically as "legacy integrated DMS".

## 1. Target market

Independent and specialty dealers where one store handles parts, serialized
units, service, rentals/storage and e-commerce together:

- Powersports (motorcycles, ATV/UTV, snowmobiles, PWC)
- Marine (boats, engines, trailers; marinas with storage/slips)
- Outdoor power equipment and compact agriculture
- Golf carts / LSVs, trailers, RVs
- Independent used-unit dealers

Initial beachhead (DEC-01/02): multi-line northern New England groups
selling RV, trailers, powersports (incl. boats/PWC/docks), equipment and
parts across Maine and New Hampshire, starting with the launch tenant
(`docs/product/launch-tenant-profile.md`).
Franchise auto is explicitly out of scope at first.

## 2. What the incumbent class does well (the bar to clear)

- Genuine breadth in a single database: parts (heavy), serialized units,
  service, real double-entry accounting, rentals, e-commerce/shipping.
- Automatic manufacturer price-file updates across hundreds of vendors.
- Multi-store, role permissions, mobile companion apps for service and
  counting.
- Integrations with distributors, catalogs, webstores, credit/F&I,
  payments.
- Data conversion included at onboarding.

Parity on this breadth is the entry ticket; DEALER.AI must be a true
drop-in replacement (see `docs/plan/MASTER_PLAN.md`, parity tranches).

## 3. Observed weaknesses of the incumbent class

- Aging UX and architecture (browser apps from the late 2000s with
  incremental updates); mouse-heavy, slow counter flows.
- Little or no agent/AI surface; automation limited to scheduled emails,
  price files and order flows; REST APIs narrow (e-commerce oriented).
- Mobile = companion apps, not offline-first.
- Accounting/subledger drift requiring manual reconciliation.
- Concurrent-user pricing that discourages adding staff to the system.
- Thin modern digital retail and compliance automation (8300, TCPA
  consent ledger, Safeguards logging).

## 4. Differentiation

1. **Provably correct books.** Kernel-verified double-entry with
   subledger == GL at every transaction boundary. Pitch: "month-end close
   in hours, never a plug entry."
2. **Agent-native operations.** Voice-to-RO, packing-slip receiving,
   status desk, warranty pre-audit, watchdog — governed by tiered
   permissions the dealer can trust.
3. **Counter speed.** Keyboard-first, local-fast, hardware-integrated.
4. **Compliance built in.** Consent ledger, 8300 automation, OFAC, PII
   encryption and access logging out of the box.
5. **Open & portable.** Documented APIs, webhooks, full export any time,
   STAR-aligned external contracts.
6. **Fair pricing.** Unlimited named users per store, priced per store +
   usage-based agent work (see below).

## 5. Pricing sketch (hypothesis — to validate)

| Component | Hypothesis |
|---|---|
| Platform per store | Flat monthly per rooftop, unlimited users incl. techs |
| Agent work | Usage-based (per resolved task / per 1k agent actions) with included allowance |
| Onboarding | Fixed migration fee per store, credited back over 12 months |
| Integrations | Included for standard connectors; premium for bespoke |
| Payments | Optional processing margin (revenue share) |

## 6. Go-to-market

- Design partners: 3–5 dealers (incl. the founding team's own operations
  network) in the beachhead segment; migration concierge.
- Channels: industry trade shows, dealer 20-groups, distributor
  partnerships, OEM dealer councils.
- Proof assets: reconciliation demo (live subledger == GL), counter
  speed-run video, agent ROI dashboards from design partners.
