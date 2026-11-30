# ADR-0005 — Money as integer cents; WAC in micro-cents

Status: Accepted

## Decision
All monetary amounts are `bigint` cents. Weighted-average unit costs are
`bigint` micro-cents (1e-6 cent). Rounding to cents happens only at
posting, with residuals posted to 6990 Rounding. No floating point in any
money path (lint rule).
