---
name: production-debugging
description: "Diagnose an incident using logs, metrics and deployment evidence."
---

# production-debugging

## Purpose and activation

Diagnose an incident using logs, metrics and deployment evidence. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Identify timeline, impact and recent changes. Collect bounded, redacted evidence and validate hypotheses.
2. Prefer reversible mitigations, track health and preserve incident evidence.

## Security requirements

Confirm before production actions, infra mutations, deletion or rollback.

## Acceptance and verification

- Report confirmed cause or uncertainty, mitigation criteria and recovery checks.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
