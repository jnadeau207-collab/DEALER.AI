# Kernel Contract (shell ↔ kernel)

Status: draft v0. The kernel is pure; this file defines the
language-neutral interface the shell calls. Each function has a Bend 2
implementation (proved) and a TypeScript reference implementation
(`app/src/kernel-ref/`) kept equivalent by differential property tests.

## Identifier mapping (K-12)

Kernel uses `Nat` ids. The shell maps per call:
- `tenant_id` UUID → `Nat` via a per-process stable interning table; only
  equality matters to the kernel.
- `account_id` → the 4-digit account number plus an entity discriminator
  (`entity_ordinal * 10000 + account_number`).
- `idempotency_key` → interned `Nat`; uniqueness is enforced by the DB, not
  the kernel.

## Functions (v0)

| Function | Input | Output | Law |
|---|---|---|---|
| `is_balanced` | JournalEntry | Bool | Law 1 |
| `well_formed` *(K-01)* | JournalEntry | Bool | Law 1b |
| `reverse_entry` | JournalEntry, Nat | JournalEntry | Law 2 |
| `can_transition_unit` | UnitState, UnitState, Bool | Bool | Law 3 |
| `same_tenant` | CommandContext | Bool | Law 4 |
| `can_execute` | CommandContext | Bool | Law 5 |

## JSON wire format

```json
{ "JournalEntry": { "tenant_id": 1, "idempotency_key": 42,
    "lines": [ { "account_id": 11300, "side": "Debit",  "cents": 1299 },
               { "account_id": 14400, "side": "Credit", "cents": 1299 } ] } }
```

```json
{ "CommandContext": { "actor_tenant": 1, "target_tenant": 1,
    "role": "AgentTier2", "risk": "Tier2ApprovalRequired", "human_approved": true } }
```

Enum spellings are exactly the Bend constructor names.

## Calling rule

The shell MUST call `can_execute` and every applicable law for a command
*before* opening the write transaction, and the DB enforces the
storage-level equivalents (balance, immutability, tenant RLS) inside it.
