---
name: filament-admin
description: "Build or modify Filament panels, resources, widgets and actions."
---

# filament-admin

## Purpose and activation

Build or modify Filament panels, resources, widgets and actions. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Inspect panel provider, installed version, models and existing resources. Reuse form/table components and scoped queries.
2. Eager-load expensive relationships and make actions transactional where needed.

## Security requirements

Apply resource policies and tenant scoping to queries, relations and actions.

## Acceptance and verification

- Test unauthorized action and export, validation, filter and pagination.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
