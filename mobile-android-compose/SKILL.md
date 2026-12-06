---
name: mobile-android-compose
description: Build Android applications in Kotlin and Jetpack Compose with lifecycle-aware state, adaptive UI, and resilient local behavior.
---

# Android Compose

- **Activate when:** Building or changing native Android features implemented with Kotlin and Jetpack Compose.
- **Boundary / Pair with:** Use mobile-android-ui-ux for product interaction and visual design; use mobile-android-council-audit for a separate read-only engineering audit.


Keep UI declarative and state ownership explicit. Design around lifecycle changes, process death, and variable device conditions rather than the emulator's happy path.

## Architecture

- Hoist state to the lowest shared owner and expose immutable UI state plus explicit events. Keep one-off effects (navigation, messages) separate from renderable state.
- Use lifecycle-aware collection and make ViewModels responsible for screen-level state, not composables or global singletons.
- Model loading, empty, content, error, and retry states deliberately. Persist user-visible work that must survive process death or offline intervals.
- Use repositories to isolate data sources. Request permissions in context and degrade gracefully when they are unavailable.

## UI and quality

- Use Material 3/the product design system consistently, adaptive layouts, semantic labels, and touch targets appropriate to Android.
- Keep expensive transformations out of frequently recomposed paths; use stable keys for lists and measure before introducing optimization complexity.
- Test state reducers/ViewModels separately from Compose, then test critical accessibility and navigation flows on device configurations that matter.

Read [references/android-state-and-resilience.md](references/android-state-and-resilience.md) for state ownership and persistence choices.

## Verification

- Exercise rotation, background/foreground, process recreation where relevant, no-network behavior, permission denial, and at least one narrow and one large-screen layout.

## Output contract

Return an Android Compose Feature Summary containing changed screens/state contracts, lifecycle and persistence behavior, permission/offline states, accessibility/adaptive checks, and build/test results.
