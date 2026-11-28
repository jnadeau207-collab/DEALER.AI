# Dealer.AI

Dealer.AI is an agent-native dealership operating system for independent and specialty dealers. It unifies CRM, parts and serialized inventory, purchasing, sales/POS, deals and F&I, service, warranty, rentals, shipping/e-commerce, accounting, workforce, communications, reporting, integrations, and controlled AI automation.

## Product thesis
A dealership enters operational facts once. They flow correctly through customer records, units, inventory, work orders, documents, subledgers, and financial statements. Employees, integrations, workflows, and AI agents use the same validated business operations.

Dealer.AI is not a chatbot over disconnected software. It is the dealership's operating system and source of truth, with agents as governed operators.

## Non-negotiable rules
- Financial and inventory correctness outrank convenience or visual polish.
- Posted journals and inventory movements are immutable; corrections are explicit transactions.
- Every consequential operation is a typed, permission-checked, idempotent command.
- Tenant isolation applies to APIs, jobs, search, files, analytics, logs, and agents.
- Agents cannot bypass permissions, invent consent, or silently commit high-risk actions.
- Integrations are observable, replayable, versioned, and reconcilable.
- Data export and migration are first-class capabilities.
- Completion is proven by end-to-end workflows and reconciliation, not screens.

## Documentation

### Expanded implementation specifications
- [Canonical dealership workflows](docs/DEALER_WORKFLOWS.md)
- [Data architecture](docs/DATA_ARCHITECTURE.md)
- [Integration blueprint](docs/INTEGRATION_BLUEPRINT.md)
- [Security, privacy, and compliance control catalog](docs/CONTROL_CATALOG.md)
- [Agent governance](docs/AGENT_GOVERNANCE.md)
- [Operations and SRE](docs/OPERATIONS_AND_SRE.md)
- [Master plan](docs/MASTER_PLAN.md)
- [Capability matrix](docs/CAPABILITY_MATRIX.md)
- [Research and evidence register](docs/RESEARCH.md)
- [Domain glossary](docs/DOMAIN_GLOSSARY.md)
- [State machines](docs/STATE_MACHINES.md)
- [Accounting posting matrix](docs/ACCOUNTING_POSTING_MATRIX.md)
- [Security and privacy](docs/SECURITY_AND_PRIVACY.md)
- [API contracts](docs/API_CONTRACTS.md)
- [Migration plan](docs/MIGRATION_PLAN.md)
- [Test strategy](docs/TEST_STRATEGY.md)
- [Roadmap](docs/ROADMAP.md)
- [Architecture decisions](docs/adr/README.md)

## Status
This repository is the product planning and specification baseline. It does not claim that code, integrations, regulatory approvals, or production readiness already exist. Unresolved assumptions must be validated before implementation.

The product name is Dealer.AI. Do not place competitor names or marks in product branding, repository identity, package names, or user-facing copy.
