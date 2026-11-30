# ADR-0001 — Hybrid architecture: verified Bend 2 kernel + TypeScript/Postgres shell

Status: Accepted (from AGENTS.md §3)

## Context
Correctness of money, inventory and permissions is the product's core
promise. Legacy systems drift because invariants live scattered in app code.

## Decision
Invariants live in a pure, formally verified kernel (`/core`, Bend 2).
Everything with I/O lives in the shell (`/app`, TypeScript; PostgreSQL).
The shell must call the kernel before any consequential commit.

## Consequences
+ Laws are explicit, proved, and reviewable.
+ Shell remains a mainstream stack with a large hiring pool.
− Young toolchain risk → mitigated by ADR-0002.
− Two languages; contract in `core/CONTRACT.md`.
