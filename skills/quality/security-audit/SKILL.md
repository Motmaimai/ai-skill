---
name: security-audit
description: "Review application code and configuration for defensive security findings."
---

# security-audit

## Purpose and activation

Review application code and configuration for defensive security findings. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Map trust boundaries and inspect auth, access, validation, storage, secrets and dependencies using read-only review.
2. Rank by demonstrated reach and impact. Propose fixes and regression checks within scope.

## Security requirements

Use sanitized test data. Avoid production probes and exposure of credentials.

## Acceptance and verification

- Report source evidence, affected boundary and safe verification of remediation.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
