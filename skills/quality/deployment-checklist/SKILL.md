---
name: deployment-checklist
description: "Prepare or review a deployment and recovery procedure."
---

# deployment-checklist

## Purpose and activation

Prepare or review a deployment and recovery procedure. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Inventory environment, artifacts, migrations, compatibility, health checks and rollout gates.
2. Define smoke checks, telemetry and rollback triggers with accountable ownership.

## Security requirements

Obtain approval before production, destructive or infrastructure changes. Guard secrets.

## Acceptance and verification

- Verify artifact provenance, health checks and rollback rehearsal in a safe environment.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
