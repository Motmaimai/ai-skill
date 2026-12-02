---
name: notification-management
description: "Design preferences, channels and delivery lifecycle across notifications."
---

# notification-management

## Purpose and activation

Design preferences, channels and delivery lifecycle across notifications. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Map transactional versus optional events, recipient preferences, dispatch and delivery history.
2. Move channel work off the critical path and deduplicate per event/recipient/channel.

## Security requirements

Enforce tenant visibility. Respect consent and retention.

## Acceptance and verification

- Verify opt-out, retry, channel outage and cross-tenant boundary.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
