---
name: third-party-api
description: "Integrate an external API with bounded failure behavior."
---

# third-party-api

## Purpose and activation

Integrate an external API with bounded failure behavior. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Confirm contract, authentication, scopes and environment. Isolate transport behind existing app boundaries.
2. Set timeout and retry policy for transient idempotent requests. Validate responses and instrument latency.

## Security requirements

Keep credentials external, allowlist destinations and minimize transmitted data.

## Acceptance and verification

- Use mocks for timeouts, malformed responses, rate limits and retries.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
