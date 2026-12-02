---
name: telegram-notification
description: "Send Telegram notifications through a bot for approved recipients."
---

# telegram-notification

## Purpose and activation

Send Telegram notifications through a bot for approved recipients. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Confirm bot/chat onboarding and destination mapping. Render escaped templates and queue messages.
2. Handle retries, rate limits, duplicate alerts and terminal delivery failures.

## Security requirements

Keep bot tokens out of URLs in logs and omit private/payment details from messages.

## Acceptance and verification

- Test mock success, rate limit and invalid recipient handling.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
