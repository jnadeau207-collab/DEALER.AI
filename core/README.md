# /core — Verified Domain Kernel (Bend 2)

Pure logic only (AGENTS.md §3): double-entry validation, costing math, state
machines, agent permission evaluation. No I/O.

| File | Purpose |
|---|---|
| `LAWS.bend` | Kernel laws v0 (as ratified) |
| `CONTRACT.md` | Shell ↔ kernel interface and wire format |
| `KERNEL_REVIEW.md` | Findings against research; proof plan (K-00 … K-13) |

The TypeScript reference implementation lives in `app/src/kernel-ref/` and
must stay semantically identical (ADR-0002).
