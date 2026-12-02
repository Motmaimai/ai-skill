---
name: file-storage
description: "Implement local or object storage interfaces and secure file delivery."
---

# file-storage

## Purpose and activation

Implement local or object storage interfaces and secure file delivery. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Choose existing adapter. Define ownership, object keys, upload limits, metadata and lifecycle.
2. Use bounded streams and idempotent cleanup. Separate public assets from protected resources.

## Security requirements

Validate type, enforce access at download and keep signed links short-lived.

## Acceptance and verification

- Test path traversal prevention, permission boundaries, failed uploads and lifecycle transitions.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
