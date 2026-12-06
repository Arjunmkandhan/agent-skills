---
name: mobile-android-ui-ux
description: Design and build user-first, modern Android interfaces and feature-rich experiences with discoverable actions, accessible interactions, adaptive visual systems, and independently maintainable feature slices.
---

# Android UI/UX and Product Feature Engineering

Build Android experiences around successful user tasks, user agency, and maintainable feature boundaries.

- **Activate when:** designing or implementing Android screens, navigation, feature interactions, visual systems, or user-facing product workflows.
- **Boundary / Pair with:** Use mobile-android-compose for Compose lifecycle/state resilience and mobile-android-council-audit for a separate read-only adversarial review.

## Delivery loop

1. Inspect the actual UI stack, project guidance, routes, state, storage, dependencies, tests, and Git status.
2. Define the target user, primary task, success state, non-goals, data volume, permission needs, and failure/recovery states.
3. Map primary, secondary, contextual, advanced, and destructive actions; every visible control needs a real outcome.
4. Design loading, empty, populated, selection, offline, permission-denied, pending, error, retry, and Undo states as relevant.
5. Apply consistent visual tokens, responsive/adaptive layouts, semantic accessibility, and platform conventions.
6. Keep feature ownership and state boundaries explicit; implement a cohesive slice and verify lifecycle, accessibility, and target form factors.

Read [references/feature-workflow.md](references/feature-workflow.md) for detailed interaction and architecture guidance. Use [UX patterns](references/ux-patterns-and-gestures.md), [design tokens and audit](references/design-tokens-and-audit.md), and [modular UI architecture](references/modular-ui-architecture.md) for deeper decisions.

## Output contract

Return an Android Interaction & Feature Handoff: user/task goals, screen/action map, state and recovery flows, visual/accessibility constraints, feature boundaries, changed paths, and build/test evidence.