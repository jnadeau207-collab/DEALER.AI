# AGENTS.md — DEALER.AI Engineering & Governance Rules

This file governs all human contributors and AI coding agents working on `DEALER.AI`.

## 1. Clean-Room Development Mandate
- **Zero Competitor Artifacts:** Never reference, copy, scrape, or replicate proprietary UI layouts, database schemas, API payloads, report templates, or workflows from any existing DMS vendor.
- **No Competitor Names:** Never place competitor names or marks in code, comments, commit messages, package names, documentation, or UI copy.
- **Synthetic Data Only:** Never commit or test with real dealership customer records, VINs, financial statements, or vendor price files. Use generated synthetic fixtures only.
- **Universal Business Rules:** Base all specifications and code strictly on public accounting standards (GAAP double-entry), standard retail/service operations, and original architecture.

## 2. The 8 Non-Negotiable Architecture Rules
1. **Correctness First:** Financial and inventory correctness outrank convenience or visual polish.
2. **Immutable Ledgers:** Posted journals and inventory movements are append-only. Never write `UPDATE` or `DELETE` paths for posted records; corrections must be explicit reversing/adjusting transactions.
3. **Typed, Idempotent Commands:** Every consequential operation must be a typed, permission-checked, idempotent command.
4. **Hard Tenant Isolation:** Tenant boundaries apply to every API route, database query (Postgres RLS), background job, search index, file store, analytics query, log, and AI agent tool.
5. **Governed Agents:** Agents use the exact same command bus as human users. Agents cannot bypass permissions, invent customer consent, or silently commit Tier 2/Tier 3 actions.
6. **Observable Integrations:** External integrations must be versioned, replayable, idempotent, and reconcilable.
7. **First-Class Portability:** Data export and migration are core features, not afterthoughts.
8. **Proof Over Screens:** A feature is complete only when end-to-end workflows, reconciliation checks, and formal proofs pass.

## 3. Hybrid Architecture Boundary (Bend 2 Core + Application Shell)
- **Verified Domain Kernel (`/core` — Bend 2):**
  - Owns double-entry GL validation, inventory costing math, serialized unit/RO state machines, and agent permission evaluation.
  - All invariants live in `LAWS.bend` and accompanying `PROOF.bend` files.
  - Pure logic only—no direct I/O, HTTP, or database drivers inside the Bend 2 kernel.
- **Application Shell (`/app` — TypeScript / PostgreSQL):**
  - Owns HTTP/TLS, authentication, Postgres Row-Level Security (RLS), webhooks, PDF generation, and UI.
  - Must invoke the compiled Bend 2 kernel before committing any consequential state transition or GL posting.

## 4. Mandatory Pre-Commit Verification
Before proposing or committing any change, agents and contributors must verify:
1. `bend check LAWS.bend` passes with zero errors or unproven holes (`...`) in touched modules.
2. No `UPDATE`/`DELETE` queries exist against immutable ledger or inventory movement tables.
3. Every new command includes an `idempotency_key`, `tenant_id`, and `ActionRisk` classification.
4. No competitor names, proprietary terms, or real-world PII appear anywhere in the diff.

## 5. Repository Hygiene
- Keep this repository detached from any upstream fork history before shipping production code.
- Update `docs/` specifications whenever a domain invariant or API contract changes.
