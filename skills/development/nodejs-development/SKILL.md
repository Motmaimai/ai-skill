---
name: nodejs-development
description: "Implement a Node.js service or runtime feature using repository conventions."
---

# nodejs-development

## Purpose and activation

Implement a Node.js service or runtime feature using repository conventions. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Check runtime engines, lockfile, module system, entry point and framework. Reuse middleware and contracts.
2. Propagate cancellation, cap concurrency and avoid synchronous I/O on request paths.

## Security requirements

Validate boundaries, redact secrets and use environment configuration.

## Acceptance and verification

- Run targeted tests and verify startup, errors and graceful shutdown.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
