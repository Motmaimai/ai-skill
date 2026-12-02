---
name: database-migration
description: "Plan and test a schema or data migration with deployment compatibility."
---

# database-migration

## Purpose and activation

Plan and test a schema or data migration with deployment compatibility. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Review current schema and constraints. Choose expand/backfill/contract when required. Plan safe ordering.
2. Batch backfills and estimate lock duration. Validate invariants and document forward recovery or reversible steps.

## Security requirements

Confirm production migration, data deletion or rollback before execution.

## Acceptance and verification

- Run on representative fixtures and verify counts, indexes, old/new compatibility and interrupted execution.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
