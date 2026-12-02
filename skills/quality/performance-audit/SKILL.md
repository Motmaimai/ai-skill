---
name: performance-audit
description: "Investigate latency, throughput or resource usage with repeatable measurements."
---

# performance-audit

## Purpose and activation

Investigate latency, throughput or resource usage with repeatable measurements. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Choose representative workload, metric and baseline. Trace bottlenecks in queries, network, CPU and rendering.
2. Change one factor per comparison and measure percentiles or distributions when practical.

## Security requirements

Use sanitized fixtures and seek approval for production load tests.

## Acceptance and verification

- Report workload, before/after numbers, variance and regressions.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
