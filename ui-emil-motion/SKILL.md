---
name: ui-emil-motion
description: Design, implement, review, and optimize purposeful interface animation using precise easing, timing, interruptibility, gesture physics, and frame-budget discipline.
---

# Emil Kowalski Design Engineering: Motion

- **Activate when:** Adding or reviewing transitions, animations, drawers, toasts, menus, gestures, page transitions, or diagnosing janky motion.
- **Boundary / Pair with:** Run as the third and final stage after ui-impeccable and ui-better-interface. Use ui-better-interface for holistic UI issues and mobile-cross-platform for platform-specific gesture/thread constraints.

Motion should communicate cause and effect, preserve continuity, and make interfaces feel responsive. Animation is not decoration by default: remove it when it adds latency or noise.

## Workflow

1. Inventory the animated elements, trigger, properties, driver, duration/easing, and whether motion is interruptible.
2. Decide whether motion improves comprehension or feedback. Prefer no animation for high-frequency keyboard/pointer actions and repetitive controls.
3. Choose the correct pattern: CSS transitions for simple state changes; WAAPI or an animation library for complex sequences, springs, exits, or gesture-driven motion.
4. Use transform and opacity by default. Avoid `transition: all`; specify exact properties.
5. Choose easing by intent: ease-out for entrances/responses, ease-in for exits, and spring-like motion for physical/gesture-driven interactions. Use asymmetric enter/exit timing.
6. Preserve interruption: users should be able to reverse or redirect an in-progress interaction without waiting for a keyframe sequence to finish.
7. Respect reduced-motion preferences and gate hover-only effects to hover-capable pointers.
8. Measure performance on representative hardware. Diagnose causes before adding `will-change`; never treat a fast development laptop as proof.

Read [references/motion-engineering.md](references/motion-engineering.md) for timing, performance and review standards.

## Guardrails

- Avoid `scale(0)` entrances and abrupt appearances from nothing; use a small scale with opacity when appropriate.
- Do not animate layout properties unless the visual result requires it and measurement supports it.
- Avoid state updates on every animation frame in React; use a motion value or direct element style where appropriate.
- Add `will-change` only for a measured issue and remove it when no longer needed.
- Keep motion consistent with the component's personality and platform conventions.

## Output contract

Return a Motion Design & Verification Report: motion inventory, intended purpose, chosen timing/easing/driver, accessibility behavior, performance evidence, code locations, and remaining device-level verification.
