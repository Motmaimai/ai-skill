---
name: task-planning
description: "Plan changes spanning multiple components, migrations or meaningful dependencies."
---

# task-planning

## Purpose and activation

Plan changes spanning multiple components, migrations or meaningful dependencies. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Identify inputs, deliverables, constraints, affected entry points and failure modes. Order slices by dependency.
2. Each step should end with an observable verification. Use a short checklist for small changes.

## Security requirements

Identify approvals for production, destructive changes and external actions.

## Acceptance and verification

- Check that every requested outcome maps to a step and verification.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
