---
name: website-auth
description: "Implement web authentication, authorization and account recovery."
---

# website-auth

## Purpose and activation

Implement web authentication, authorization and account recovery. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Reuse framework identity/session features. Model roles, scoped permissions and policies. Design email verification and reset lifecycle.
2. Apply rate limits, rotate sessions after login, invalidate reset tokens and scope queries to identity or tenant.

## Security requirements

Enforce server-side authorization and secure cookie/CSRF settings. Prevent account enumeration.

## Acceptance and verification

- Test denied roles, cross-tenant access, session rotation, expiry and repeated reset use.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
