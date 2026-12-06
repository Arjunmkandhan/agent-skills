---
name: mobile-cross-platform
description: Build Flutter or React Native applications with native-quality interaction, offline-aware state, and platform-specific integration boundaries.
---

# Cross-Platform Mobile

- **Activate when:** Building or reviewing Flutter or React Native applications and platform-specific integration boundaries.
- **Boundary / Pair with:** Use backend-api-architecture for service contracts and ui-accessibility-audit for web-specific accessibility work.


Share product behavior where it helps; do not force a shared abstraction over platform conventions, permissions, or performance-critical code.

## Product and architecture

- Choose Flutter or React Native based on the existing product, team capability, native integration needs, and performance constraints—not novelty.
- Separate UI, application state, data/cache, and platform adapters. Make navigation, deep links, analytics, and error reporting testable behind interfaces.
- Treat network data as cached state with freshness, retry, conflict, and offline behavior defined per user action. Do not present an optimistic update as durable until reconciliation succeeds.
- Handle iOS and Android lifecycle, permissions, keyboard/safe-area behavior, accessibility, and release signing as first-class concerns.

## Delivery

- Pin native and JavaScript/Dart dependencies, minimize bridge/plugin surface, and evaluate plugin maintenance before making it foundational.
- Profile startup, list scrolling, image loading, and memory on representative physical devices before adding low-level optimizations.

Read [references/mobile-platform-boundaries.md](references/mobile-platform-boundaries.md) for choices that should remain platform-aware.

## Verification

- Test supported OS versions and form factors, offline/slow network, denied permissions, interrupted deep links, and app relaunch.
- Run native build and release checks for both platforms when the change touches shared code or native configuration.

## Output contract

Return a Cross-Platform Delivery Summary containing framework/platform decisions, shared versus native boundaries, offline/lifecycle behavior, dependency choices, supported-device checks, and build/test results.
