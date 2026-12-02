---
name: code-review
description: "Review a diff for actionable correctness, security and regression findings."
---

# code-review

## Purpose and activation

Review a diff for actionable correctness, security and regression findings. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Read diff and relevant callers. Trace changed behavior and analyze data and error paths.
2. Prioritize introduced issues with a concrete trigger and consequence. Verify with existing tests where feasible.

## Security requirements

Keep secrets out of notes and respect read-only scope unless edits are requested.

## Acceptance and verification

- Anchor findings to exact lines and report verification gaps.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
