---
name: context-optimization
description: "Reduce context pressure from large search, source, log, history, build and test outputs."
---

# context-optimization

## Purpose and activation

Reduce context pressure from large search, source, log, history, build and test outputs. Use this workflow when the task directly requires this capability. For incidental changes, follow the existing project conventions and requested scope.

## Prerequisites

Confirm repository instructions, installed versions and the relevant entry point before choosing an implementation.

## Implementation workflow

1. Find symbols first, then open bounded line ranges. Prefer available Context Mode for filtering large output, RTK for supported CLI summaries, or bounded native output.
2. Keep exact errors and status. Re-open raw relevant source before edits. Save evidence paths, decisions and pending checks before compaction.

## Security requirements

Filter secrets before output enters a tool or index.

## Acceptance and verification

- Check actual registered metadata. Avoid overlapping hooks. Preserve shell exit codes and read raw errors on ambiguity.
- Record remaining verification gaps with the affected behavior.

## References

Use [output routing](references/output-routing.md) when several tools can handle a large result.
