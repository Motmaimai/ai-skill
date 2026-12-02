---
name: website-analytics
description: "Add privacy-aware traffic, engagement and conversion analytics."
---

# website-analytics

## Purpose and activation

Add privacy-aware traffic, engagement and conversion analytics. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Define page, visitor/session, source/UTM, search, product, conversion and checkout/registration events. Attach consent and retention rules.
2. Collect asynchronously, filter bots, deduplicate retries and aggregate. Add real-time views only where needed.

## Security requirements

Minimize identifiers. Redact search payloads and enforce consent and retention.

## Acceptance and verification

- Test consent changes, duplicate events, expiry, funnel correctness and page-load overhead.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
