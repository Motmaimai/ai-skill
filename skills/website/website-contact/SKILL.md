---
name: website-contact
description: "Build contact submission, admin triage and notifications."
---

# website-contact

## Purpose and activation

Build contact submission, admin triage and notifications. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Validate contact records. Enforce spam controls. Persist before enqueueing user email or admin notification. Track handling status.
2. Keep response fast and retries idempotent. Deduplicate spam and avoid blocking on mail.

## Security requirements

Rate-limit and redact PII in logs and notifications. Protect admin access.

## Acceptance and verification

- Test invalid input, bot/rate limits, handler access, delivery retry and state transitions.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
