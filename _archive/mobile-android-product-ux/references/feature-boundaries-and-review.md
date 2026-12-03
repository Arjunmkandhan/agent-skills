# Feature Boundaries and UX Review

Use this checklist for features with multiple screens, state transitions, persistence, or cross-feature effects.

## 1. Feature contract

Record:
- User problem and desired outcome.
- Entry point(s), exit path(s), and navigation ownership.
- Inputs, outputs, events, and visible states.
- Domain rules and authorization/permission requirements.
- Persistence owner and retention expectations.
- Dependencies on other features.
- Failure, retry, cancellation, and rollback behavior.
- Acceptance criteria and out-of-scope behavior.

## 2. Dependency direction

Prefer a one-way dependency flow that matches the existing app architecture:

```text
Screen / UI components
        ↓ user events, immutable state
Screen state owner (e.g. ViewModel)
        ↓ use-case or domain operation
Repository / feature contract
        ↓
Database, preferences, network, platform API
```

This is a conceptual guide, not a mandate to introduce every layer. A small feature can remain simpler. Avoid reverse dependencies, UI components reaching directly into unrelated feature internals, and multiple competing sources of truth.

## 3. Independence test

Ask:
- Can this feature be changed without rewriting unrelated screens?
- Can its UI be hidden or removed without leaving dangling routes/actions?
- Are its persistence changes backwards-compatible?
- Does it introduce a global singleton, global mutable state, or a dependency used only for a trivial operation?
- Are events and interfaces narrow enough for another feature to integrate without knowing implementation details?
- Does failure remain contained, or can it crash/disable unrelated app sections?
- Can core behavior be tested without rendering the full application?

If the feature is not worth a separate module, keep a clear package/component boundary rather than adding Gradle complexity.

## 4. Regression and failure review

Test both the happy path and the boundaries:
- Rapid repeated action.
- Empty or stale data.
- Partial operation failure.
- Network unavailable / permission denied.
- Rotation, background/foreground, process recreation when relevant.
- Feature disabled or removed.
- Existing data/preferences from older app versions.
- Navigation into and out of the feature.
- Adjacent features that share state or storage.

## 5. Review findings

For each issue, state:
- Evidence and exact affected path/symbol.
- User-visible consequence.
- Severity and confidence.
- Whether the issue is confirmed or a risk hypothesis.
- Smallest safe correction.
- Regression coverage required.

Do not recommend abstraction, modularization, or a new library without explaining the concrete problem it solves and its maintenance/runtime cost.
