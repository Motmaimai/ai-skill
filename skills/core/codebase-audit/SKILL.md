---
name: codebase-audit
description: "Assess architecture, module gaps, duplication and technical debt in an existing repository."
---

# codebase-audit

## Purpose and activation

Assess architecture, module gaps, duplication and technical debt in an existing repository. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Trace representative routes through domain services and data access. Inventory modules and compare only with agreed scope.
2. Rank design, DB, security and performance findings by impact and evidence. Distinguish measurements from hypotheses.

## Security requirements

Use read-only inspection. Redact sensitive evidence.

## Acceptance and verification

- Cite file and line, impact, confidence and a verification step for each finding.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
