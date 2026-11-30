# ADR-0007 — External API aligned to STAR retail domain model via adapters

Status: Proposed

## Context
STAR published a JSON/OpenAPI Retail Automotive Domain Model in January
2026 (with service/labor-op updates since). Alignment lowers OEM/lender
integration cost. Specialty concepts (multi-serial packages, storage,
rentals) have no equivalent.

## Decision
Internal model stays specialty-native. External API exposes STAR-aligned
resources via an adapter layer where equivalents exist; extensions live
under our namespace. Evaluate STAR membership before Tranche 6.
