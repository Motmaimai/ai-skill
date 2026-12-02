---
name: caching-strategy
description: "Design cache keys, TTL, invalidation and concurrency for a measured workload."
---

# caching-strategy

## Purpose and activation

Design cache keys, TTL, invalidation and concurrency for a measured workload. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Find source of truth and readers/writers. Scope keys by tenant, locale and representation.
2. Invalidate after commit and handle stampedes, stale reads and cache outage.

## Security requirements

Avoid shared keys for private values or authorization decisions.

## Acceptance and verification

- Test cache hit/miss, write invalidation, concurrency and degraded behavior.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
