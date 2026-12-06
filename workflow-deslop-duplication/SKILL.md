---
name: workflow-deslop-duplication
description: Detect, prioritize, and prevent duplicated implementation patterns using repository search and Deslop when available.
---

# Duplication Control

- **Activate when:** Adding helpers, tests, business logic, adapters, or repeated UI patterns, or auditing a codebase for duplicated logic.
- **Boundary / Pair with:** Pair with workflow-safe-refactoring to consolidate confirmed duplication and workflow-code-reviewer to review the resulting diff.

Prevent avoidable duplication without turning every similarity into an abstraction.

## Workflow

1. Inspect repository instructions, existing architecture, and nearby implementations before creating new code.
2. Search for equivalent behavior, not only identical text: compare inputs, outputs, side effects, invariants, and error handling.
3. When Deslop CLI or its MCP integration is installed, use it to find ranked duplicate clusters and inspect both sides of each candidate. Do not assume it exists; report unavailable tooling and use repository-native search instead.
4. Prefer the existing canonical implementation when it expresses the same contract. Extend it only when the new behavior belongs to its responsibility.
5. Consolidate confirmed copies only when a shared implementation improves locality and keeps dependencies clear. Similar-looking code with different invariants may legitimately remain separate.
6. Before introducing a helper, ask whether it removes meaningful repeated complexity or merely adds indirection.
7. After edits, run focused tests, lint, type checks, and duplication scan where available. Compare the report against the baseline and explain newly introduced or intentionally retained duplication.

## Prevention rules

- Search before writing a function, helper, validation rule, serializer, or test fixture.
- Reuse canonical domain rules and shared utilities; do not duplicate policy in multiple layers.
- Keep abstractions cohesive and local to the concept they own.
- Avoid broad mechanical deduplication that merges unrelated concepts or creates excessive configuration.
- Never delete tests or weaken assertions to make a duplication report pass.

Read [references/duplication-review.md](references/duplication-review.md) for investigation and decision criteria.

## Output contract

Return a concise Duplication Report: scan method/tool availability, highest-confidence clusters with file locations, canonical candidate, proposed or completed consolidation, justified exceptions, tests/checks run, and remaining uncertainty.
