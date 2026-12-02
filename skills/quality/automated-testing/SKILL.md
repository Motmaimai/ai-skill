---
name: automated-testing
description: "Add or repair automated coverage for application behavior and regressions."
---

# automated-testing

## Purpose and activation

Add or repair automated coverage for application behavior and regressions. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Choose the lowest layer that can reproduce the behavior. Use repository fixtures and deterministic state.
2. Cover success, boundaries and failure behavior with targeted tests, then run relevant regression suites.

## Security requirements

Mock third-party and live systems. Avoid production credentials or data.

## Acceptance and verification

- Ensure tests fail on the defect and pass with the fix when reproducible.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
