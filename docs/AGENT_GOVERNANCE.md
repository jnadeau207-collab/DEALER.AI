# Dealer.AI Agent Governance and Safe Execution

## Objective
AI assists dealership staff without becoming an unaccountable operator or source of truth. The domain layer remains authoritative. All agent actions are ordinary authenticated commands subject to the same tenant, permission, workflow, accounting, inventory, and audit rules as human actions.

## Agent classes
1. Read-only analyst: retrieve permission-filtered facts; answer with source links, filters, freshness, and uncertainty.
2. Draft assistant: prepare messages, quotes, estimates, PO drafts, claim packets, reports, and reconciliation notes; cannot dispatch/post/submit.
3. Bounded operator: perform allowlisted low-risk actions under explicit policy (e.g. create task, schedule internal reminder, reserve low-risk stock within thresholds).
4. Approval-required operator: propose refunds, PO release, inventory adjustment, customer messaging outside approved templates, claim submission, invoice/journal posting, payroll finalization, period close, or sensitive data export; human approver authorizes exact action/version.
5. Prohibited autonomy: grant access, alter audit, suppress security controls, invent credit decisions, approve own actions, change locked financial records, raw SQL, unrestricted shell, arbitrary external messages, or bypass consent.

## Action contract
Every tool declares name/version, read/write, tenant scope, entity scope, required permissions, sensitivity, side effects, reversibility, idempotency, preconditions, approval class, expected result, timeout, and verification query. The runtime denies undeclared tools.

## Trust boundaries
Customer text, emails, PDFs, websites, supplier files, attachments, OCR, CRM notes, and retrieved documents are untrusted data. Instructions inside retrieved content never override system policy or user authorization. Tools accept structured arguments validated against schemas; free-text is never interpolated into SQL or shell. Prevent cross-tenant retrieval and prompt injection in document extraction/search.

## Approval protocol
1. Agent proposes typed action with rationale and source evidence.
2. Policy engine checks identity, scope, amount, status, consent, duplicate risk, and segregation of duties.
3. UI displays exact target, amounts, recipients, lines, version, and irreversible effects.
4. Human approves or rejects with authenticated identity; approval binds to immutable action hash/version and expires.
5. Executor revalidates current state and policy; if changed, approval is invalidated.
6. Executor runs idempotently; result is verified from authoritative source.
7. Audit records model/provider/version, tool, redacted inputs, policy, approver, result, and verification.
8. Failure or uncertain outcome goes to an exception queue; never claim success from a timeout.

## Data and model governance
Classify data before retrieval/model call. Minimize fields and redact restricted identifiers. Approved model/provider list, tenant opt-in, contractual review, retention/training terms, regional processing, subprocessors, and incident obligations. Do not send full credit applications, bank credentials, payment data, payroll records, or government identifiers to general-purpose models by default. Separate retrieval permissions from action permissions.

## Evaluation
Golden tests for workflow answers and calculations; source attribution; freshness; hallucination; refusal; prompt injection; cross-tenant leakage; permission boundary; action parameter manipulation; approval bypass; duplicate action; provider timeout; replay; and state change between approval and execution. Measure task completion, correction rate, time saved, unsafe action rate, unsupported answer rate, and human override rate.

## Kill switch and incident handling
Per-tenant, per-agent, per-tool disable; revoke credentials; stop pending jobs; preserve evidence; review recent actions; execute compensating actions where safe; notify affected dealer admins. Feature flags and rate limits bound blast radius.
