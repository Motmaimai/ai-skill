---
name: project-detection
description: "Identify the stack and conventions of an unfamiliar repository before planning changes."
---

# project-detection

## Purpose and activation

Identify the stack and conventions of an unfamiliar repository before planning changes. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Read repo instructions, then manifests, lockfiles and targeted entry points. Inspect only relevant applications in a monorepo.
2. Map runtime, framework, package manager, DB, frontend, auth, admin and modules with evidence and confidence. Distinguish installed from configured.

## Security requirements

Never print .env values. Use example env keys.

## Acceptance and verification

- Run scripts/detect-project.ps1 in the toolkit when available. Corroborate unknowns with scoped search.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
