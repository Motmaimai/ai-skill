---
name: website-media
description: "Implement media library, image ingestion, optimization and storage lifecycle."
---

# website-media

## Purpose and activation

Implement media library, image ingestion, optimization and storage lifecycle. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Validate type, size and decoded dimensions. Generate WebP and thumbnails. Store ALT metadata and expose responsive lazy-loaded images.
2. Use content hashes for duplicate candidates, stable storage keys and reference-based orphan review.

## Security requirements

Treat filenames and uploads as untrusted. Require approval before deleting ambiguous references.

## Acceptance and verification

- Test hostile/oversized uploads, transforms, permissions and duplicate/orphan detection.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
