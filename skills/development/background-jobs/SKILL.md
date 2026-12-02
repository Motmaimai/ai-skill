---
name: background-jobs
description: "Move deferred work to queues or improve job reliability."
---

# background-jobs

## Purpose and activation

Move deferred work to queues or improve job reliability. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Define idempotency key, transaction boundary, dispatch-after-commit and retry/backoff behavior.
2. Bound job size, concurrency and deadlines. Expose failure and dead-letter recovery.

## Security requirements

Pass stable IDs in payloads and minimize sensitive data. Scope worker access.

## Acceptance and verification

- Test duplicates, transient and terminal failures and recovery.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
