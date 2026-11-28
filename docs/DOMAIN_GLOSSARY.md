# Dealer.AI Domain Glossary

| Term | Meaning |
|---|---|
| Tenant | Customer organization and primary data-isolation scope. |
| Legal entity | Legally distinct business with tax identity and accounting ledger. |
| Location | Physical/operational store; may share or have separate legal entity. |
| Department | Parts, service, sales, rentals, or administration. |
| Warehouse/bin | Inventory holding area and specific stock location. |
| Contact | Person or organization record participating in activity. |
| Customer | Contact with a customer relationship; not a duplicate identity. |
| Lead | Newly captured or unqualified prospective interest. |
| Opportunity | Managed potential sale with stage, owner, value, next action. |
| Major unit | Serialized vehicle/equipment identified by VIN, serial, or HIN. |
| Part | Catalog/inventory item tracked by SKU/part number and quantity. |
| Supersession | Directed relationship showing one part replaces another. |
| Fitment | Compatibility between part and unit/model attributes. |
| On hand | Physical quantity recorded at location/bin, subject to stock status. |
| Available | On-hand less unavailable, reserved, or allocated quantities. |
| Reserved | Quantity held for demand under a defined policy/period. |
| Allocated | Quantity committed to a specific order/job. |
| On order | Supplier quantity requested but not received. |
| Backorder | Demand not fulfilled due to insufficient available supply. |
| Special order | Customer-linked procurement demand. |
| Purchase order | Authorized supplier request for goods/services. |
| Receipt | Evidence goods/services were received against an order. |
| Vendor invoice | Supplier billing document, distinct from PO and receipt. |
| Landed cost | Cost required to bring inventory to usable location/state. |
| Cost stack | Separately traceable acquisition cost components for a unit. |
| Quote | Non-posting, versioned, time-bounded commercial offer. |
| Sales order | Accepted demand/fulfillment instruction, may precede invoice. |
| Invoice | Posted sale/receivable with frozen price/tax/line snapshot. |
| Deposit | Customer funds held as liability until applied/recognized. |
| Tender | Payment method/instrument. |
| Payment application | Allocation of received funds to open items. |
| Cash drawer | Controlled cashier session with float, tenders, and close. |
| Deal | Commercial transaction involving units, trades, products, and funding. |
| F&I | Finance/insurance product presentation and documentation workflow. |
| Trade-in | Customer unit acquired as part of a deal, with new inventory identity. |
| Funding | Confirmation/receipt of lender or third-party deal proceeds. |
| Repair order | Service work authorization and operational/financial record. |
| Job/operation | Discrete work item within repair order. |
| Estimate version | Immutable proposed scope/price version submitted for approval. |
| Authorization | Approval of exact scope/version and amount by authorized party. |
| Internal RO | Work billed to internal department/entity, not retail customer. |
| Warranty claim | Reimbursement request under warranty/service contract. |
| Claim settlement | Provider approved/paid amount, possibly different from claim. |
| Rebate/holdback | Incentive earned under program eligibility and recognition rules. |
| Rental asset | Unit configured for rental availability/lifecycle. |
| Reservation | Time-bounded hold on inventory or rental availability. |
| RMA | Return merchandise authorization and return lifecycle. |
| Subledger | Detailed operational accounting records reconciling to GL. |
| General ledger | Authoritative double-entry financial ledger. |
| Journal | Immutable accounting entry of balanced journal lines. |
| Posting rule | Versioned mapping from business event to accounts/dimensions/timing. |
| Reconciliation | Matching related records and surfacing missing/duplicate/divergent facts. |
| Outbox event | Durable event committed atomically with source transaction. |
| Idempotency key | Stable request identity preventing duplicate business effects. |
| Aggregate version | Monotonic version for concurrency/stale-write detection. |
| Agent action | AI tool invocation with declared scope, permissions, and side effects. |
| Approval policy | Rule determining who must authorize an action and when. |
