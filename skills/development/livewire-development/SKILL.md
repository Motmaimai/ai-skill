---
name: livewire-development
description: "Implement reactive Livewire components in an existing Laravel stack."
---

# livewire-development

## Purpose and activation

Implement reactive Livewire components in an existing Laravel stack. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Identify component lifecycle, render dependencies and validation boundaries. Keep state minimal and delegate domain changes.
2. Limit unnecessary network requests and queries. Use stable keys in repeated markup.

## Security requirements

Treat public properties and action parameters as user input. Authorize every mutation.

## Acceptance and verification

- Test hydration, validation, repeated actions and DOM behavior.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
