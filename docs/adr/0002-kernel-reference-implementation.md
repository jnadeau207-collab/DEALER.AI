# ADR-0002 — TypeScript reference implementation of kernel laws

Status: Accepted

## Context
Bend 2 is newly released (2026). Binding/compilation to the Node shell
may lag; we cannot block delivery on toolchain maturity, nor relax laws.

## Decision
Maintain `app/src/kernel-ref/` implementing every kernel function with
identical semantics. Differential property tests compare it to the Bend
build once the toolchain is pinned (K-00). The shell calls the kernel
through one interface; the implementation behind it is swappable.

## Consequences
+ Delivery proceeds; laws enforced from day one.
− Two implementations to keep equal → differential tests mandatory in CI.
