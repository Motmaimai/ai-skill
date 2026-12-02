---
name: website-blog
description: "Build publishing and administration for articles, authors, categories and tags."
---

# website-blog

## Purpose and activation

Build publishing and administration for articles, authors, categories and tags. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Model posts, taxonomy and authors. Wire rich text, featured media, draft, scheduled and published state plus authorized preview.
2. Use stable slug, SEO metadata, related content, search and pagination. Evaluate schedule in a consistent timezone.

## Security requirements

Sanitize rendered rich text and block draft discovery and access.

## Acceptance and verification

- Test timing boundaries, permissions, public filters, stable pagination and search indexes.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
