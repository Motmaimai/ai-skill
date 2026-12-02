---
name: dependency-audit
description: "Assess dependency vulnerabilities, licensing and update compatibility."
---

# dependency-audit

## Purpose and activation

Assess dependency vulnerabilities, licensing and update compatibility. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Read manifest and lockfile. Use trusted advisory sources, distinguish runtime and dev dependencies and inspect reachability.
2. Prefer compatible fixes. Explicitly scope major upgrades and run affected builds/tests.

## Security requirements

Treat package scripts as executable code and avoid printing registry credentials.

## Acceptance and verification

- Verify advisory resolution, expected lockfile changes and tests.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
