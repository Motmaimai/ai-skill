---
name: email-notification
description: "Implement transactional email templates, queuing and delivery handling."
---

# email-notification

## Purpose and activation

Implement transactional email templates, queuing and delivery handling. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Choose existing mail transport. Map events to templates, recipients and consent rules. Queue after commit.
2. Deduplicate repeated events and track retries, bounces and delivery where supported.

## Security requirements

Store credentials outside source. Redact recipient data and escape HTML templates.

## Acceptance and verification

- Verify text/HTML rendering and retry behavior with a fake or sandbox.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
