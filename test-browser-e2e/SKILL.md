---
name: test-browser-e2e
description: Build or run browser end-to-end tests for critical user journeys with stable, user-visible assertions.
---

# Browser End-to-End Testing

- **Activate when:** Designing or executing browser-based end-to-end tests for critical user journeys and integration behavior.
- **Boundary / Pair with:** Use test-tdd-unit for fast lower-level coverage and workflow-ci-triage for remote CI failures or PR review threads; pair with [automation-browser-use](../automation-browser-use/SKILL.md) for authorized exploratory browser interaction.


Use browser tests to protect high-value journeys and integration boundaries, not to duplicate unit-test coverage.

## Test design

- Start from a user outcome: sign in, checkout, a key mutation, permission boundary, or regression path. Keep each test independent and state its prerequisites.
- Prefer accessible roles, labels, and durable test IDs for selectors. Never target layout position, generated class names, or arbitrary timing.
- Seed known test data through supported APIs or fixtures. Keep credentials and secrets out of recordings, screenshots, and committed configuration.
- Await observable readiness (network response, enabled control, page state) rather than using fixed sleeps. Stub only dependencies that are outside the behavior being tested.
- Capture traces, screenshots, console errors, and relevant server logs on failure; retain artifacts long enough to diagnose flakes.

## Execution

- Run a fast, deterministic smoke suite on each relevant change and reserve broad device/browser matrices for CI or release gates.
- Treat flaky tests as defects: identify the environmental or synchronization assumption before retrying repeatedly.

Read [references/e2e-test-boundaries.md](references/e2e-test-boundaries.md) when selecting coverage or debugging flakes.

## Verification

- Run locally in the same configuration used by CI when feasible, then verify failure artifacts are useful by intentionally breaking one assertion.

## Output contract

Return an E2E Coverage & Execution Report containing critical journeys, fixtures, browser/runtime configuration, assertions, run results, failure artifacts, and known flakiness or gaps.
