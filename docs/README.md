# DEALER.AI Documentation Map

| Layer | Path | Nature |
|---|---|---|
| Governance | [`/AGENTS.md`](../AGENTS.md) | Binding rules for humans and AI agents |
| Kernel | [`/core`](../core) | Formal laws, contract, review |
| Doctrine | [`doctrine/`](doctrine) | **Normative** — chart of accounts, posting rules, state machines, command catalog, agent governance, tenancy & security, glossary |
| Architecture | [`architecture/`](architecture) | System shape, data model, integrations |
| Decisions | [`adr/`](adr) | Architecture decision records |
| Plan | [`plan/`](plan) | [Readiness audit](plan/READINESS_AUDIT.md) · [Definition program](plan/PLATFORM_DEFINITION_PROGRAM.md) · [Agent build protocol](plan/AGENT_BUILD_PROTOCOL.md) · [Decisions](plan/DECISIONS.md) · [Status](plan/STATUS.md) · [Master plan](plan/MASTER_PLAN.md) |
| Specs | [`spec/`](spec) | Spec template, golden scenarios (frozen once signed) |
| UX | [`ux/`](ux) | Screen inventory, design system (D-03) |
| Research | [`research/`](research) | Descriptive domain research R-01 … R-11 |
| Product | [`product/`](product) | [Launch tenant profile](product/launch-tenant-profile.md) |
| Strategy | [`strategy/positioning.md`](strategy/positioning.md) | Market, differentiation, pricing hypothesis |

Precedence when documents disagree: AGENTS.md → core laws → doctrine →
ADRs → architecture → plan → research. A change to an invariant or API
contract must update the doctrine in the same change (AGENTS §5).

## Research index
- [R-01 Parts & inventory](research/01-parts-inventory.md)
- [R-02 Serialized units](research/02-serialized-units.md)
- [R-03 Service & warranty](research/03-service-warranty.md)
- [R-04 Sales, desking & F&I](research/04-sales-fi.md)
- [R-05 Rentals, storage, e-commerce](research/05-rentals-storage-ecommerce.md)
- [R-06 Accounting & GL](research/06-accounting-gl.md)
- [R-07 Integrations](research/07-integrations.md)
- [R-08 Compliance & security](research/08-compliance-security.md)
- [R-09 Counter ergonomics & hardware](research/09-counter-ergonomics-hardware.md)
- [R-10 Migration & cutover](research/10-migration-cutover.md)
- [R-11 Agent workflows](research/11-agent-workflows.md)
- [R-12 Market archetypes & lessons](research/12-market-archetypes.md)
- [R-13 UX: tablet selling, signing & documents](research/13-ux-tablet-signing-documents.md)
- [R-14 Accounting depth](research/14-accounting-depth.md)
- [R-15 Jurisdiction pack: Maine & New Hampshire](research/15-jurisdiction-maine-new-hampshire.md)
