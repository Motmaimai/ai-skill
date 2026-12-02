---
name: website-settings
description: "Manage editable website-wide branding, contact and public configuration."
---

# website-settings

## Purpose and activation

Manage editable website-wide branding, contact and public configuration. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Define typed defaults and service access. Wire name, logo, favicon, hotline, email, address, social links, header/footer, SEO defaults, maintenance and public integrations into admin.
2. Validate updates and invalidate versioned cache on commit. Keep defaults usable before initialization.

## Security requirements

Keep secrets in environment or secret storage. Authorize writes and audit sensitive changes.

## Acceptance and verification

- Test cache invalidation, fallback, role restrictions and maintenance behavior.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
