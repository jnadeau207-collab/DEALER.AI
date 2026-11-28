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


## Expanded source review (reviewed 2026-11-28)

The following are primary sources. Their applicability is limited to the statute, rule, standard, or technical behavior described by each source; they are not blanket certifications for Dealer.AI or every dealer.

### A. Dealer information security and privacy
**FTC Safeguards Rule business guidance (A):** https://www.ftc.gov/business-guidance/resources/ftc-safeguards-rule-what-your-business-needs-know  
Establishes the requirement for covered financial institutions to maintain a written information security program with administrative, technical, and physical safeguards. Product implication: security program evidence, risk assessment, assigned security responsibility, access control, encryption, MFA, monitoring/testing, training, service-provider oversight, incident response, and governance reporting belong in the product's operational control plane.

**FTC automobile dealer Safeguards Rule FAQs (A/B; staff guidance, expressly not binding on the Commission):** https://www.ftc.gov/business-guidance/resources/automobile-dealers-ftcs-safeguards-rule-frequently-asked-questions  
Explains that many automobile dealers arranging consumer financing or leasing may be financial institutions under the Rule, and distinguishes customer information derived from financing from ordinary sales/customer data. Product implication: classify and segregate finance-derived information; do not assume every record in a dealership CRM has the same legal classification; do not assume the same applicability for every specialty-dealer vertical. Dealer counsel must map activities and entities.

### B. Communications
**FTC CAN-SPAM compliance guide (A):** https://www.ftc.gov/business-guidance/resources/can-spam-act-compliance-guide-business  
Explains that message primary purpose determines commercial vs transactional/relationship treatment and that mixed messages can be commercial depending on subject and content placement. Product implication: store message purpose, template/content version, sender, recipient, opt-out evidence, and delivery history; classify at send time; do not treat all messages to existing customers as transactional.

**FCC small entity guide for TCPA text-message rulemaking (A):** https://docs.fcc.gov/public/attachments/DA-24-910A1.pdf  
Provides an official guide to rules adopted in the cited FCC proceeding. Product implication: channel-specific consent/suppression, evidence, provider controls, and legal review are necessary; exact TCPA and state-law applicability must be confirmed for each campaign and dealer.

### C. Payments
**PCI Security Standards Council standards overview (A):** https://www.pcisecuritystandards.org/standards/  
Describes PCI DSS as baseline requirements for environments storing, processing, or transmitting payment account data and identifies related P2PE and secure-software standards. Product implication: minimize card-data exposure with hosted capture/approved terminals and tokens; map all components that can affect the payment environment; do not claim tokenization alone removes PCI scope.

### D. Electronic records and signatures
**15 U.S.C. § 7001, E-SIGN Act (A):** https://uscode.house.gov/uscode-text?req=granuleid:USC-prelim-title15-section7001&num=0&edition=prelim  
The statute gives electronic records/signatures legal effect in covered commerce but imposes additional conditions for consumer disclosures that must be provided in writing, including affirmative consent and specified disclosures, withdrawal, paper-copy, and contact-update information. Product implication: capture exact consent text/version and affirmative act, document hash/version, signer identity/evidence, delivery/view/sign events, withdrawal and paper-copy processes, and durable reproduction. A generic e-sign checkbox is not a complete legal analysis.

### E. Consumer reports and finance workflows
**FTC Fair Credit Reporting Act statutory reference (A):** https://www.ftc.gov/legal-library/browse/statutes/fair-credit-reporting-act  
Consumer report access requires a purpose specified by the Act; users of reports for credit/insurance/employment decisions have obligations including adverse-action notices. Product implication: require purpose-bound access, separate restricted report data from general CRM, audit each access, prohibit marketing reuse, and implement reviewable adverse-action workflow where applicable. Provider and dealer counsel must validate permissible-purpose and notice rules.

### F. Used vehicle disclosure workflow
**FTC Dealer's Guide to the Used Car Rule (A):** https://www.ftc.gov/business-guidance/resources/dealers-guide-used-car-rule  
Describes applicability and Buyers Guide display/delivery requirements for covered used-car dealers, and identifies exclusions and state-specific differences (including Maine and Wisconsin state exemptions due to similar regulations). Product implication: disclosures must be jurisdiction- and vehicle-class-aware, generated from final negotiated terms, versioned, and linked to unit/deal/delivery evidence. This is not a universal requirement for every powersports/equipment transaction.

### G. Tax and business record evidence
**IRS business recordkeeping guidance (A):** https://www.irs.gov/businesses/small-businesses-self-employed/recordkeeping  
States records should be retained as long as needed to substantiate income/deductions and employment tax records at least four years. Product implication: retention is record-type and event-specific; do not apply a single arbitrary TTL to all dealership data. Preserve supporting documents for purchases, sales, payroll, asset basis, and tax reporting.

### H. Secure software development and application verification
**NIST SP 800-218 SSDF v1.1 (A):** https://csrc.nist.gov/pubs/sp/800/218/final  
Provides secure software development practices that can be integrated into an SDLC. Product implication: security requirements, protected build/release processes, vulnerability response, dependency controls, and supplier assurance are development gates rather than a late penetration-test task.

**OWASP ASVS 5.0.0 (A):** https://asvs.owasp.org/  
A verification standard for modern web applications and services. Product implication: convert applicable requirements into testable release controls, map evidence to requirements, and maintain explicit verification levels appropriate to risk.

### I. Database correctness and tenant isolation
**PostgreSQL transaction isolation documentation (A):** https://www.postgresql.org/docs/current/sql-set-transaction.html  
Documents isolation levels and serialization failures. Product implication: reservation/allocation/payment/close workflows must handle concurrency and safe retry; serializable transactions may abort and callers must retry idempotently.

**PostgreSQL row security documentation (A):** https://www.postgresql.org/docs/current/ddl-rowsecurity.html  
Documents row-level security policies and notes table-owner privileges can bypass ordinary RLS unless configured appropriately. Product implication: use RLS as defense in depth, test using actual non-owner runtime roles, and retain application-level authorization. Do not rely on RLS as the only tenant boundary.

## Evidence-derived product decisions
1. Financially sensitive data is purpose-bound and separately permissioned; ordinary CRM visibility is not sufficient authorization for credit/F&I records.
2. Message classification and consent are evaluated at send time, not merely when a campaign is created.
3. E-signature records preserve the precise document and consent state; signed artifacts cannot be silently replaced.
4. Payment architecture minimizes scope but still requires a provider/acquirer/QSA determination of applicable obligations.
5. Inventory reservation and payment application are concurrency-sensitive domain transactions with idempotent retries.
6. Regulatory forms/disclosures are jurisdiction, vehicle-class, transaction, and effective-date dependent; build versioned rules/templates and dealer review, not hard-coded universal forms.
7. Retention is a policy matrix by record category, jurisdiction, event, legal hold, and substantiation purpose.
8. Secure software practices and verification evidence are release gates, not optional process documentation.

## Open research and validation backlog
- Obtain written applicability analysis for each target vertical and state; do not extrapolate auto-dealer rules to powersports or equipment.
- Validate Maine-specific used vehicle disclosure requirements separately from federal Used Car Rule exemptions.
- Validate federal/state privacy, breach notice, data broker, biometric, call recording, SMS, email, and telemarketing rules for target dealer footprint.
- Validate consumer credit-report permissible purpose, adverse action, identity theft red flags, document retention, and vendor data flow with counsel.
- Obtain PCI scope determination from acquiring bank/QSA and review terminal/payment provider contracts.
- Obtain real partner API specifications, commercial agreements, certification requirements, rate limits, and sandbox credentials before estimating adapters.
- Validate accounting posting matrix with dealership CPA/controller for each vertical, inventory method, tax jurisdiction, and legal entity.
- Run dealer interviews and observe actual day-in-the-life workflows; public sources do not define dealership-specific exception handling or current competitor feature behavior.
