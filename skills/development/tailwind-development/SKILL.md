---
name: tailwind-development
description: "Implement responsive styling using the installed Tailwind major and existing design tokens."
---

# tailwind-development

## Purpose and activation

Implement responsive styling using the installed Tailwind major and existing design tokens. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Inspect build setup and existing layouts. Reuse semantic styling and native responsive variants.
2. Keep classes statically discoverable where required. Avoid needless custom CSS or duplicated utilities.

## Security requirements

Preserve focus visibility, contrast and reduced motion.

## Acceptance and verification

- Verify production CSS, narrow/wide layouts, focus and content overflow.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
