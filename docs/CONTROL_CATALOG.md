# Dealer.AI Security, Privacy, and Compliance Control Catalog

## Status and scope
This catalog translates authoritative guidance into product controls. It is not a legal opinion or compliance certification. Obligations depend on the dealer's activity, entity, jurisdiction, data, and provider role. Counsel and qualified security assessors must determine applicability.

## 1. GLBA / FTC Safeguards Rule workstream
The FTC explains that covered financial institutions must maintain a written information security program with administrative, technical, and physical safeguards. FTC auto-dealer FAQs explain that many automobile dealers arranging consumer financing or leases qualify as financial institutions for this purpose; the scope is activity-specific and the FAQ is staff guidance, not a binding Commission rule.

Product controls:
- Data inventory and classification for nonpublic personal/financial information.
- Tenant/dealer security program evidence: risk assessment, designated qualified individual, written policies, access controls, encryption, MFA, logging/monitoring, testing, staff training, service-provider oversight, incident response, and annual governance reporting.
- Restricted F&I data zone, least privilege, just-in-time access, field masking, export controls, access reason, and high-risk access alerts.
- Vendor register with security assessment, contract safeguards, subprocessor inventory, incident notice terms, and reassessment.
- Incident workflow captures discovery time, scope, data categories, affected records, containment, evidence, counsel decision, regulator/customer notice decision, and deadlines.
- Retention and secure disposal for paper/digital files, backups, exports, and vendor copies.

Do not assume all powersports, equipment, marine, or other specialty dealers have identical GLBA applicability. The model should be capable of supporting strict controls without asserting every customer is legally covered.

## 2. FCRA / consumer report controls
Consumer reports may only be accessed for a permissible purpose. Build explicit purpose selection, identity of requesting user, consumer relationship/context, provider authorization, consent/disclosure evidence where required, and purpose-specific access. Block casual CRM enrichment or marketing use of credit report data. Store report data separately from general customer profile; restrict display/export; log each access; support adverse-action workflows and required notices when applicable. Never let an AI agent infer or invent a permissible purpose or make credit decisions.

## 3. PCI and payment data boundaries
PCI SSC describes PCI DSS as applying to environments that store, process, or transmit payment account data, and separately identifies point-to-point encryption and secure software standards. Design to minimize scope:
- Hosted payment fields or certified terminal/provider capture; Dealer.AI stores provider token/reference, brand/last-four only where permitted, transaction ID, and status.
- Never store sensitive authentication data (e.g. full track data, security code, PIN data) after authorization.
- Keep card data out of application logs, analytics, prompts, exports, screenshots, and support tooling.
- Separate payment terminal/device management and provider secrets.
- Scope network/system components that can impact payment environment; obtain acquirer/QSA advice and required validation.
- Reconcile authorization/capture/void/refund/chargeback/provider batch/bank settlement as distinct states.

Tokenization and hosted fields reduce exposure but do not automatically remove PCI obligations.

## 4. Communications consent and suppression
CAN-SPAM guidance distinguishes transactional/relationship email from commercial email by primary purpose; mixed messages can become commercial based on subject and placement/content. The system must classify message purpose at send time, preserve sender/subject/content/template version, include required identity/address/opt-out mechanics for commercial messages, and process opt-outs promptly.

For SMS/voice, build channel-specific consent and suppression, source/timestamp/wording evidence, sender identity, opt-out keywords, reassigned-number/invalid-number handling where provider supports it, quiet-hour/jurisdiction policy, and a suppression check immediately before dispatch. Do not assume an email opt-out equals SMS consent or vice versa. Obtain legal review of TCPA/FCC and state mini-TCPA rules before campaign automation.

## 5. Electronic records and signatures
E-SIGN generally prevents denying legal effect solely because a record or signature is electronic, but consumer disclosures requiring writing have additional affirmative-consent and clear-disclosure requirements, including paper option, withdrawal, scope, contact updates, and paper-copy instructions. Preserve:
- exact document bytes/hash/version and template version;
- signer identity/authentication method;
- consent text/version and affirmative action;
- presentation/delivery/view/sign timestamps;
- audit certificate and provider event IDs;
- record accessibility, accurate reproduction, retention, and export;
- withdrawal and paper-delivery workflow where required.
A checkbox alone is not proof of every legally required element. Jurisdiction and document category determine applicability.

## 6. Record retention and tax evidence
IRS guidance says records must be retained as long as needed to substantiate income/deductions and employment tax records at least four years. This is not a universal retention period for every dealership record. Implement record-type and jurisdiction schedules, event-based retention triggers, legal holds, litigation preservation, secure disposal, and export. Keep supporting documents linked to accounting entries and asset basis/cost history.

## 7. Security engineering baseline
Use NIST SSDF as secure-development process guidance and OWASP ASVS as verifiable application security requirements. Require threat modeling, security requirements, protected build pipeline, dependency inventory/SBOM, code review, secret scanning, SAST/DAST, API authorization tests, vulnerability disclosure/remediation SLAs, release provenance, and incident learning. PostgreSQL RLS is defense-in-depth only; test under non-owner runtime roles and retain application-level authorization.

## 8. Control evidence and audit
Each control has owner, applicability, implementation, test procedure, evidence artifact, last tested date, finding, remediation, exception expiry, and reviewer. Reports should support dealer, provider, and auditor evidence requests without exposing unrelated tenant records.
