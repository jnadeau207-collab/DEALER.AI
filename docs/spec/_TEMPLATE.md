# SPEC-<MODULE>-<NNN> — <Title>

| Field | Value |
|---|---|
| Status | Draft / In review / **Signed** / Superseded |
| Owner (SME role) | |
| Signed by / date | |
| Related research | R-xx |
| Related doctrine | D-POST P-xx, D-FSM §x, D-CMD … |
| Launch scope | v1 / v1.1 / later |

## 1. Purpose & outcomes
What job this solves, for which persona; measurable outcomes (e.g. "walk-in
part sale ≤ 7 s human time").

## 2. Scope / non-goals
In scope: … Not in scope (explicit): …

## 3. Concepts & data
Entities, fields (type, required, validation, sensitivity class S0–S3),
relationships, identifiers. Link to data model.

## 4. Requirements
Numbered, testable, one behavior each. Use MUST/SHOULD/MAY.

| ID | Requirement | Priority | Scenarios / tests |
|---|---|---|---|
| REQ-<MOD>-001 | The system MUST … | v1 | SCN-<MOD>-001 |

## 5. Commands
Per command: name (catalog), risk tier, payload schema, preconditions/guards,
effects (state, subledger, journal rule ID, events, outbox), errors (codes +
user messages), idempotency semantics, offline-safe (Y/N).

## 6. State machine
Reference D-FSM or define here (states, transitions, guards, side effects).

## 7. Accounting
Posting rule IDs per event, including reversal and edge variants. Control
numbers on control-account lines.

## 8. Screens
Screen IDs (from `docs/ux/screen-inventory.md`) with per-screen spec link.

## 9. Permissions & settings
Permission keys used; settings consumed (ID, default, scope).

## 10. Reports & notifications
Report IDs affected; notification events → template → channel → consent class.

## 11. Documents & signatures
Documents produced, templates, signature requirements, retention.

## 12. Integrations
Connectors touched, contract references, sandbox evidence.

## 13. Non-functional
Performance budgets, offline behavior, audit, retention, security notes
(threat model link).

## 14. Edge-case catalog
Enumerated edge cases, each mapped to a requirement or explicitly out of scope.

## 15. Open questions (blocking)
| ID | Question | Options | Recommendation | Owner | Blocks |

## 16. Assumptions (non-blocking, reversible)
| ID | Assumption | Made by | Date | Revisit by |

## 17. Change log
