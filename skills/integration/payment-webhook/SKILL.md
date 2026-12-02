---
name: payment-webhook
description: "Implement provider payment event ingestion and reconciliation."
---

# payment-webhook

## Purpose and activation

Implement provider payment event ingestion and reconciliation. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Read provider verification contract and authenticate raw request before mutation. Match event, amount, currency and reference to server order.
2. Use durable event uniqueness and transactional state transitions. Handle replay, ordering and reconciliation.

## Security requirements

Keep secrets external, redact logs and use fixtures or sandbox. Never trust frontend payment state.

## Acceptance and verification

- Replay authenticated duplicates and stale/invalid events. Check atomic persistence and audit trail.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
