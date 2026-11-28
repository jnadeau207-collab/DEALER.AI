# Dealer.AI Security, Privacy, and Compliance

## Objectives
Prevent cross-tenant disclosure/mutation, unauthorized financial/inventory/payroll/customer actions, audit tampering, sensitive-data exposure, and unsafe automation. Detect, contain, investigate, and recover from incidents.

## Data classification
- Public: published inventory and public business data.
- Internal: operational notes, schedules, non-sensitive reports.
- Confidential: customer contact/purchase data, employee records, vendor pricing, financial statements.
- Restricted: government identifiers, credit reports, bank details, payment tokens, payroll details, lender stipulations, signatures, authentication secrets, and sensitive F&I documents.

Classification drives encryption, masking, access, logging, retention, export, and model-provider policy. Restricted data is excluded from ordinary logs/prompts by default.

## Threat model
External attacker, compromised employee, malicious insider, compromised integration, tenant misconfiguration, abusive support account, uploaded malware, prompt/tool injection, accidental disclosure. Risks include tenant escape, IDOR, privilege escalation, approval bypass, credential theft, injection, unsafe files, replayed transactions, data scraping, webhook spoofing, prompt injection, agent overreach, backup exposure, and incomplete incident response.

## Required controls
- Tenant scope derived from authenticated identity; never trust client tenant ID alone.
- Tenant enforcement across APIs, jobs, search, files, analytics, caches, and agents.
- MFA for privileged users, session revocation, device/session audit, least privilege, scoped service accounts, separation of duties, and just-in-time support access.
- TLS in transit, encryption at rest, field encryption/tokenization for restricted fields.
- Secrets manager, rotation, environment isolation, no credentials in source/logs.
- Append-only audit with tamper detection.
- Signed webhooks, replay protection, idempotency, rate limits, anomaly alerts.
- Malware scanning, file validation, short-lived signed URLs, access check at download.
- Dependency scanning, SBOM, code review, SAST/DAST, penetration tests, vulnerability response.
- Encrypted backups, restore drills, documented RPO/RTO, disaster recovery.
- Incident playbooks, evidence preservation, notification decision process, tabletop exercises.

## AI-specific controls
Agent identity and tenant scope are explicit. Tools are typed allowlisted domain commands/queries, never raw SQL or generic admin mutation. Tool definitions declare sensitivity, side effects, reversibility, permissions, approval, and idempotency. Retrieved content is untrusted data, not instructions. Validate outputs and sources; redact restricted fields; allowlist providers; default no provider training on tenant data; require contractual/security review before sensitive processing. Log model/provider/version, tool, redacted input, policy decision, approver, result, and verification. Agents cannot self-approve, grant permissions, alter audit, modify locked periods, or bypass guards. Provide human override and kill switch.

## Compliance workstreams
Applicability is fact-specific and counsel-led. Evaluate FTC Safeguards Rule/GLBA where applicable, FCRA and permissible purpose for consumer reports, PCI DSS scope, state privacy/breach/retention laws, electronic signatures/records, employment/payroll/tax obligations, and communications consent/opt-out. Maintain control-to-obligation mapping. Do not claim legal compliance merely because features exist.

## Security release gates
Cross-tenant tests across every data plane; no unresolved critical/high vulnerabilities; privilege/approval bypass tests; restricted-data audit/redaction tests; webhook signature/replay/idempotency tests; restore and incident tabletop; agent prompt-injection red team; penetration test and remediation evidence.
