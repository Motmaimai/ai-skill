---
name: database-optimization
description: "Tune SQL or MongoDB queries and schema from production-like evidence."
---

# database-optimization

## Purpose and activation

Tune SQL or MongoDB queries and schema from production-like evidence. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Identify a slow query shape and measure plan, cardinality and timings on representative data.
2. Compare indexes and query rewrites. Account for write cost, selectivity and pagination behavior.

## Security requirements

Use sanitized fixtures and get approval for production measurements or schema changes.

## Acceptance and verification

- Compare before/after execution plans, output correctness and workload metrics.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
