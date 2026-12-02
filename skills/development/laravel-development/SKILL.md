---
name: laravel-development
description: "Implement features in Laravel using existing application conventions and the installed major version."
---

# laravel-development

## Purpose and activation

Implement features in Laravel using existing application conventions and the installed major version. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Trace route, Form Request and controller through service and view/response. Follow this split for new projects when useful.
2. Use policies, transactions for critical writes, indexed queries, queue jobs and post-commit cache invalidation. Prefer existing models and services.

## Security requirements

Authorize actions server-side and bind validated inputs. Review mass assignment.

## Acceptance and verification

- Run targeted feature tests and verify redirects, response and persisted state.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
