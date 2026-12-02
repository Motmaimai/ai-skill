---
name: website-seo
description: "Implement metadata, crawl controls, structured data and SEO administration for public web routes."
---

# website-seo

## Purpose and activation

Implement metadata, crawl controls, structured data and SEO administration for public web routes. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Classify routable URLs by canonical host, publication and index eligibility. Implement dynamic sitemap, sitemap index as needed, robots.txt, slug and 301 mapping.
2. Resolve per-page overrides and global fallback for title, description, canonical, robots, Open Graph, Twitter Cards and JSON-LD. Add breadcrumbs, optimized images with ALT and admin preview.

## Security requirements

Exclude auth, checkout, admin, private routes and personal data from crawl surfaces. Enforce access independently.

## Acceptance and verification

- Inspect rendered HTML, robots and XML. Test redirect chains, route eligibility, preview permissions and sitemap cache invalidation.
- Record remaining verification gaps with the affected behavior.

## References

Consult the repository's relevant tests, manifests and the official documentation for the installed version.
