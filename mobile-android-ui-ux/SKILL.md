---
name: mobile-android-ui-ux
description: Design and build user-first, modern Android interfaces and feature-rich experiences with discoverable actions, accessible interactions, adaptive visual systems, and independently maintainable feature slices.
---

# Android UI/UX and Product Feature Engineering

Build Android experiences that are clear, capable, responsive, trustworthy, and easy to control. Optimize for successful user tasks—not visual novelty, screen time, or feature count.

This is the canonical Android UI/UX and product-feature skill. For deeper detail, load:
- [UX patterns and gestures](references/ux-patterns-and-gestures.md) for action placement, menus, multi-select, search/sort/filter, gestures, Back, and recovery.
- [Design tokens and audit](references/design-tokens-and-audit.md) for visual systems, themes, adaptive layouts, accessibility, performance, and pre-ship review.
- [Modular UI architecture](references/modular-ui-architecture.md) for feature boundaries, state contracts, failure isolation, and removal hygiene.

Pair with [mobile-android-compose](../mobile-android-compose/SKILL.md) for Compose lifecycle and state resilience. Use [mobile-android-council-audit](../mobile-android-council-audit/SKILL.md) for a read-only adversarial engineering audit.

## Product principles

1. Solve the user's real task. Identify the primary job, success state, frequency, and consequence before styling.
2. Keep common actions visible and advanced options discoverable in context. Do not hide important capabilities behind gestures alone.
3. Balance choice with clarity. Add search, filters, sorting, grouping, selection, reorder, export, or personalization only when they solve a real user problem.
4. Make actions predictable and recoverable. Give immediate feedback, preserve input on failure, and offer Undo when recovery is real.
5. Respect user agency, accessibility, privacy, and system conventions. Avoid deceptive prompts, artificial friction, and engagement mechanics that work against user goals.
6. Prefer the smallest architecture that protects clear ownership and limits the blast radius.
7. Measure performance and validate accessibility; do not infer them from appearance.

## Inspect before designing

For an existing app:
- Read project guidance, Git status, relevant screens, routes, data models, and current user flows.
- Identify the actual UI stack (Compose, Views, or hybrid) and follow established conventions.
- Inspect Gradle/version catalog, SDK levels, navigation, state ownership, persistence, permissions, dependencies, and relevant tests.
- Find existing limitations and hidden dependencies before proposing new features.
- Preserve unrelated changes; avoid broad migrations or refactors unless required.

For a new app, Jetpack Compose and Material 3 are sensible defaults for native Kotlin UI, but verify project requirements and dependency compatibility before choosing APIs.

## Define the interaction

For each important screen, record:
- Target user, primary task, and most important information.
- Primary, frequent secondary, contextual, advanced, and destructive actions.
- Data volume, loading/offline/error cases, permission needs, privacy constraints, and customization expectations.
- The entry point, result, state transition, and recovery path for each proposed capability.

Use consistent action placement: primary task in the main surface; frequent secondary actions near their content; item actions in item context; section actions at section level; advanced actions in a labelled overflow or sheet; destructive actions separated from routine work. Every visible control must have a real outcome and appropriate loading, disabled, error, and feedback behavior.

Load the UX reference before designing complex menus, selection modes, search/organization controls, custom gestures, Back handling, or bulk operations. Important actions need a visible or accessible alternative to swipe, drag, and long-press.

## Design the complete state flow

Consider the states relevant to the feature:
- Initial/loading, empty/first-use, and populated content.
- Search/filter no-results and selected/multi-select.
- Disabled, permission-denied, offline, stale, and partial data.
- Pending/progress, validation error, recoverable failure, and unrecoverable failure.
- Confirmation or Undo for consequential mutations.

Define Back behavior so the topmost transient interaction closes before selection/search modes and navigation. Let Material components handle their own Back behavior when possible; avoid competing global handlers and test predictive Back.

## Visual, adaptive, and accessible implementation

- Start from information hierarchy, real content, and density; then apply semantic color, typography, spacing, shape, elevation, icon, and motion tokens.
- Treat light and dark themes as first-class. Use Material 3 where appropriate, not as an excuse to accept defaults blindly.
- Adapt to available window size, orientation, split-screen, fold/unfold, and resizable windows when supported; do not rely on device-name guesses.
- Support text scaling, localization, TalkBack semantics, logical focus, keyboard/switch access, adequate contrast, and practical 48dp touch targets.
- Ensure custom gestures have accessible alternatives. Never communicate state with color alone.
- Keep expensive work off the main thread, use stable lazy-list keys, cancel obsolete work, and measure before claiming performance improvements.

Load the design reference for visual-token decisions, adaptive layouts, accessibility, or pre-ship checks.

## Feature architecture

- Keep reusable leaf composables stateless: immutable inputs and explicit callbacks.
- Keep rendering, screen state ownership, domain rules, navigation, and persistence separated according to project scale.
- Maintain one source of truth; derive counts and action availability instead of duplicating state.
- Introduce typed action extension points or feature modules only when real independent features need them.
- Optional feature failures must not blank unrelated host content.
- Document removal touchpoints: routes, registrations, storage/migrations, permissions, background work, dependencies, tests, and docs. Do not promise that deleting one folder is sufficient.

Load the modular architecture reference before cross-feature extension work, shared action surfaces, significant persistence, or feature-removal planning.

## Implementation workflow

1. Recon: inspect architecture, screens, dependencies, routes, state, storage, tests, and Git status.
2. User need: define task, success criteria, constraints, and non-goals.
3. Action map: place and justify every primary, secondary, contextual, advanced, and destructive action.
4. State design: specify loading, empty, content, selection, transient UI, failure, retry, and Undo behavior as relevant.
5. Critique: remove controls that are redundant, undiscoverable, unsafe, inaccessible, or too costly to maintain.
6. Implement a cohesive feature slice; avoid unrelated upgrades and formatting churn.
7. Verify focused tests/builds/previews, lifecycle restoration, Back/predictive Back, accessibility, themes, and adaptive layouts as applicable.
8. Review the diff and update project context/handoff files only according to repository conventions.

## Completion criteria

- The main task is clear; important options are discoverable and correctly scoped.
- Every visible action works; no dead menu entries or unexplained disabled states remain.
- Gestures, selection, sorting, filters, and reorder do not produce contradictory states.
- Relevant loading, empty, offline, permission, partial, pending, error, and recovery states are handled.
- Light/dark, adaptive sizes, enlarged fonts, TalkBack, keyboard, and touch targets are checked where relevant.
- State ownership and persistence survive the lifecycle scenarios required by the feature.
- Performance and accessibility claims are backed by evidence.
- Report exactly which checks ran and list unverified behavior honestly.
