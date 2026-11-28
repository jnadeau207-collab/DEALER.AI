# Dealer.AI Research and Evidence Register

## Purpose and method
Establish the legitimate dealership problem space. Public information can demonstrate that a workflow or integration category exists; it rarely establishes exact current semantics, contract terms, API availability, or implementation details. No proprietary reverse engineering or use of private customer data.

## Evidence classes
- A: authoritative primary source (official documentation, API specification, regulator, statute, standard).
- B: primary but limited (official product page, training material, partner announcement, dated manual).
- C: secondary (trade publication, dealer discussion, review, conference).
- D: hypothesis/inference requiring dealer validation.

Every requirement should record source, date observed, evidence class, confidence, scope, contradiction, and open question.

## Capability categories identified
Customer records, leads, sales activity, communications, calendars, customer status; parts catalog, price files, supersessions, bins, counts, assemblies, special orders, supplier ordering, transfers; serialized units, trades, cost components, title/document handling; service intake, estimates, authorization, dispatch, technician labor, parts issue, internal work, pickup/delivery, warranty; deal desk, finance products, lender/provider exchange, forms, funding, commissions; double-entry accounting, AP, AR, banking, cash drawers, budgets, payroll/time, financial reporting, period close; rental, shipping, e-commerce, order ingestion, labels/tracking, returns; APIs, imports/exports, supplier/manufacturer data, payments, and communications.

These categories are the scope baseline, not a claim that every dealer needs every capability at launch.

## Regulatory and technical anchors
1. FTC Safeguards Rule business guidance: https://www.ftc.gov/business-guidance/resources/ftc-safeguards-rule-what-your-business-needs-know
2. FTC auto-dealer guidance: https://www.ftc.gov/business-guidance/resources/ftcs-safeguards-rule-what-auto-dealers-need-know
3. NIST Secure Software Development Framework: https://csrc.nist.gov/Projects/ssdf
4. PCI Security Standards Council: https://www.pcisecuritystandards.org/
5. OpenAPI specification: https://spec.openapis.org/oas/latest.html
6. PostgreSQL documentation: https://www.postgresql.org/docs/
7. OWASP Application Security Verification Standard: https://owasp.org/www-project-application-security-verification-standard/
8. OWASP API Security: https://owasp.org/www-project-api-security/

## Discovery gaps
### Workflow semantics
Validate exact quote/order/invoice boundaries; inventory reservation and consumption timing; accounting treatment for receiving, deposits, unit sales, trades, warranty, rebates, internal service; approval/dual-control rules; split tender, partial receipt, backorder, cores, consignment, returns, chargebacks, funding unwind, negative stock, and closed-period corrections.

### Integrations
Obtain current provider specs and sandbox access for priority suppliers/manufacturers, webstores, payments, banks, tax, lenders, credit providers, payroll, shipping, e-signature, communications, and phone systems. Verify authentication, scopes, rate limits, event semantics, idempotency, data rights, commercial terms, support, and certification. Historical API references remain historical until confirmed.

### Security/compliance
Map data flows for identity, credit, finance, payment, payroll, tax, and communications. Determine dealer regulatory roles with counsel. Establish retention, deletion, breach, vendor oversight, and audit needs. Complete threat model before production sensitive data.

### Scale/operations
Measure tenants, stores, locations, users, transaction rates, price-file sizes, images, peak counter traffic. Define uptime, latency, RPO, RTO, support, escalation, and maintenance windows with pilot dealers. Validate mobile/offline needs with lot, receiving, service, and cycle-count users.

## Research operating rule
Do not convert marketing, dated training, or anecdote into hard architectural fact. Label findings observed, inferred, dealer-validated, or unresolved. Keep competitor names and marks out of product-facing artifacts.
