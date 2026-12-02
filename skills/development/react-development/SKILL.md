---
name: react-development
description: "Implement React UI behavior within the existing routing, rendering and data architecture."
---

# react-development

## Purpose and activation

Implement React UI behavior within the existing routing, rendering and data architecture. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Identify client/server boundaries and state ownership. Use existing fetching, forms and error handling.
2. Avoid duplicate derived state and unnecessary effects. Handle cancellation and stale requests.

## Security requirements

Preserve output escaping and avoid placing secrets in client bundles.

## Acceptance and verification

- Verify loading/error states, keyboard interactions and relevant component tests.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
