---
name: api-development
description: "Design or modify an HTTP API and its contracts."
---

# api-development

## Purpose and activation

Design or modify an HTTP API and its contracts. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Define resource shape, validation, identity, error model, pagination and compatibility against current consumers.
2. Document contracts and rate limits. Use bounded queries and retry-safe mutation where applicable.

## Security requirements

Apply object-level authorization, request limits and safe external callbacks.

## Acceptance and verification

- Verify success, invalid input, denied and idempotent/repeated cases.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
