---
name: test-tdd-unit
description: Design unit and integration tests that specify behavior, protect edge cases, and provide fast feedback while implementing changes.
---

# Unit and Integration Testing

- **Activate when:** Writing or improving unit and integration tests for domain behavior, boundaries, and regressions.
- **Boundary / Pair with:** Use workflow-debugger to establish a defect's root cause and workflow-safe-refactoring to characterize behavior before structural changes.


Test observable behavior and domain invariants. Keep the test's failure message useful enough to guide the next change.

## Approach

- Write or refine the behavior contract before implementation for non-trivial logic. Use a small set of readable examples rather than tests coupled to private implementation details.
- Cover boundaries, invalid inputs, state transitions, error handling, authorization, time, and concurrency when they affect the contract.
- Use real collaborators for cheap deterministic boundaries; use fakes or mocks only to isolate a slow, nondeterministic, unavailable, or dangerous dependency.
- Do not make tests pass by weakening assertions, swallowing exceptions, or snapshotting opaque output without an intentional review surface.
- Keep unit tests fast and hermetic. Move real database, HTTP, filesystem, and queue behavior to a focused integration suite with controlled fixtures.

Read [references/test-design.md](references/test-design.md) when choosing test doubles or the right test layer.

## Verification

- Confirm a meaningful defect or mutation causes the test to fail, then run the relevant test suite and its lint/type checks.

## Output contract

Return a Test Plan & Results containing behavior contracts, boundary cases, test-layer choices, commands/results, regression evidence, and untested risks.
