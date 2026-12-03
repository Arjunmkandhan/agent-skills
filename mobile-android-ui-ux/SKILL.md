---
name: mobile-android-ui-ux
description: Design and build user-first, modern Android interfaces and feature-rich experiences with discoverable actions, accessible interactions, adaptive visual systems, and independently maintainable feature slices.
---

# Android UI/UX and Product Feature Engineering

Build Android applications that users enjoy because they are clear, capable, responsive, trustworthy, and easy to control. A good app is not merely a beautiful screen: it helps people complete real tasks, discover useful options, recover from mistakes, and personalize workflows without unnecessary friction.

This is the canonical combined Android UI/UX skill. Use it for product experience, visual design, interaction design, and feature implementation decisions. Pair it with [mobile-android-compose](../mobile-android-compose/SKILL.md) for deeper Compose lifecycle, state, and process-resilience guidance. Use [workflow-git-release](../workflow-git-release/SKILL.md), [workflow-context-budget](../workflow-context-budget/SKILL.md), and [ai-agentic-workflows](../ai-agentic-workflows/SKILL.md) for their focused engineering workflows when relevant.

## Product philosophy: user convenience first

1. **Design for the user's task.** Understand who uses the app, why they open it, what success looks like, and which tasks are frequent, occasional, or high consequence.
2. **Provide useful options without overwhelming the screen.** Users value choice and control. Keep common actions visible, contextual actions near their content, and advanced options easy to discover through well-organized menus, sheets, or settings.
3. **Make capability discoverable.** Do not hide important features behind gestures alone. Provide a visible or accessible alternative for long-press, swipe, drag, and icon-only actions.
4. **Visual quality and functional completeness are equally important.** Minimal visual design must not become minimal functionality. A calm screen can still offer powerful actions one tap away.
5. **Make interactions predictable and reversible where possible.** Provide immediate feedback, sensible confirmation, Undo for reversible operations, and recovery paths for failures.
6. **Prefer coherent feature boundaries.** A feature should be changeable, testable, and removable with limited impact on unrelated screens. Do not introduce architectural complexity without a concrete benefit.
7. **Respect user agency.** Support useful preferences and personalization. Do not use deceptive prompts, manipulative notification patterns, artificial friction, or engagement mechanics that optimize time spent at the expense of user goals.
8. **Measure before optimizing.** Do not claim smoothness, accessibility, or performance based only on appearance or assumptions.

## 1. Inspect the product and project before designing

For an existing app:

- Read the project structure, README and relevant `CONTEXT.md`, `PLAN.md`, or changelog files when present.
- Identify Kotlin/Java, Jetpack Compose, XML Views, or hybrid UI. Follow the existing stack; do not migrate UI technology solely to make a screen easier to redesign.
- Inspect Gradle/Version Catalog dependencies, min/target/compile SDK, navigation, theme tokens, persistence, feature modules, tests, and established code conventions.
- Inspect the real screen, data model, current actions, and reachable flows. Do not design from filenames or screenshots alone.
- Identify existing limitations, user-visible gaps, and dependencies before proposing features.
- Preserve unrelated user changes and avoid broad refactors unless the task requires them.

For a new app, choose a suitable Android-native architecture and design system from the product requirements. Jetpack Compose and Material 3 are good defaults for new native Kotlin UI, but verify project and dependency compatibility before using specific APIs or components.

## 2. Understand users, tasks, and useful feature options

Before styling a screen, record:

- Target users and the main job they are trying to complete.
- Primary task and most important information.
- Frequent, secondary, contextual, advanced, and destructive actions.
- Content volume, expected data variability, and common edge cases.
- Accessibility, localization, device, offline, privacy, and permission constraints.
- What users should be able to customize and what should remain a sensible default.

Create an **action inventory** for important screens and content items. Treat the following as a candidate checklist, not a mandatory feature list:

- Search within the relevant scope.
- Sort by meaningful attributes and choose direction.
- Filter and group by useful attributes.
- Change list/grid/compact presentation where content benefits.
- Select multiple items and perform valid bulk actions.
- Reorder items where a manual order is meaningful.
- Open item-specific actions without leaving the current workflow.
- Share, export, import, refresh, sync, download, or manage content when the domain supports it.
- Adjust section-level preferences.
- Undo reversible changes and recover from errors.

For each proposed capability, explain the user problem it solves, frequency/value, entry point, behavior, state/persistence needs, accessibility alternative, and maintenance cost. Do not add an option merely because another app has it.

**Choice is not clutter:** offer sensible defaults, then expose relevant alternatives in context. Too many equal-weight choices can slow users down. Prioritize by frequency, consequence, and task context.

## 3. Design an intuitive action hierarchy

Classify actions and place them where users expect to find them.

- **Primary action:** the screen's main task. Give it clear prominence without competing primary buttons.
- **Frequent secondary action:** visible near the relevant content or in a compact action area.
- **Item-level contextual action:** next to or inside the item's overflow menu.
- **Section-level action:** in the app bar or section header when the action applies to that entire section.
- **Advanced or infrequent action:** a clearly labelled overflow menu, bottom sheet, or settings surface.
- **Destructive action:** separate from routine actions, state the consequence, and confirm only when the risk justifies it.

### Overflow menus and contextual controls

- Use a top-right overflow (`⋮`) when the screen has meaningful secondary actions that do not deserve permanent toolbar space. Do not force an overflow menu onto screens with no useful secondary actions.
- Use item-level overflow for actions that affect one row/card/record. Use section-level overflow for actions that affect the entire list or section.
- Group related actions by meaning (for example, View and organize; Section tools; Preferences; Destructive actions). Use dividers only when they clarify groups.
- Use concise verb-plus-object labels such as "Sort by date", "Select items", or "Export playlist".
- Keep action ordering consistent across similar screens. Use icons to aid scanning, not replace labels for unfamiliar actions.
- Hide actions that are genuinely irrelevant to the current context. Disable temporarily unavailable actions when the user benefits from knowing they exist; explain why when the reason is not obvious.
- Prefer a compact `DropdownMenu` for a short set of immediate actions. Consider a `ModalBottomSheet` when options need descriptions, more room, sub-options, or a small form. There is no universal item-count threshold; decide from content, touch ergonomics, and interaction complexity.
- Never add dead menu entries. Every visible action must have an implemented outcome, loading/disabled/error behavior, and appropriate feedback.

Read [references/ux-patterns-and-gestures.md](references/ux-patterns-and-gestures.md) for interaction choreography and action placement examples.

## 4. Build complete interaction flows

A feature is not complete when its default screen looks correct. Define its states and transitions.

For relevant screens/components consider:

- Initial/loading.
- Empty and first-use.
- Content.
- Search/filter no-results.
- Selected/multi-select.
- Disabled and permission-denied.
- Offline, stale, or partially available data.
- Progress for long-running operations.
- Partial success/failure for batch work.
- Recoverable and unrecoverable error.
- Undo or confirmation for impactful mutations.

Use geometry-matched skeletons only when they help communicate expected content and prevent jarring layout shifts. For short operations, a compact progress indicator or immediate state change may be better. Never leave a skeleton indefinitely when the request has failed.

Keep previous content visible during refresh where useful. A failure to load one item should not replace an otherwise usable collection with a full-screen error. For batch work, report which items succeeded or failed when partial completion is possible.

## 5. Multi-select and bulk operations

Use multi-select for collections where users naturally manage several objects together (files, photos, messages, tracks, tasks, records). Do not add it where it has no useful follow-up action.

A complete selection experience should define:

- Entry by long-press as a shortcut, plus a visible/accessibly labelled "Select items" action when the feature is important or not obvious.
- A clear selected state using semantic checked/selected state and visual cues; never color alone.
- Contextual app bar with close/exit and a live count (for example, "3 selected").
- Select all and clear selection when meaningful; explain the scope if it applies only to visible/filtered items.
- High-value bulk actions in an easy-to-reach contextual bar; less frequent actions in overflow or a sheet.
- In selection mode, tapping an item toggles selection rather than opening it.
- Stable item IDs so selection survives sorting, reordering, and list updates correctly.
- Defined behavior when filters, pages, refreshes, or data changes affect selected items.
- Explicit exit and correct Back behavior.
- Accessible selection entry and operation without depending on long-press.

Do not assume all selected items support every action. Derive available actions from item capabilities, and explain partial outcomes if a batch can partially succeed. Confirm consequential bulk deletion with the affected count and consequence. Prefer Undo for reversible changes.

## 6. Search, sorting, filtering, grouping, and manual order

Keep these concepts distinct:

- **Search** narrows by a query.
- **Filter** includes/excludes items based on criteria.
- **Sort** computes order from a field and direction.
- **Group** clusters items into meaningful sections.
- **Manual order** is a user-authored sequence, commonly via drag-and-drop.

Design rules:

- Add search when it reduces real navigation or scanning effort. Define scope, clear action, suggestions/recents if useful, no-results, cancellation, and offline behavior.
- Use filters for attributes users understand. Show active filters and provide a clear/reset path.
- Show the current sort key and direction. Tapping the active sort can reverse direction only when that behavior is evident.
- Define deterministic tie-breaking, null/missing values, and default order.
- Do not combine manual order with automatic sort without explaining which takes precedence.
- Provide list/grid/compact switches only when each mode offers a useful content advantage.
- Keep preferences at the correct scope: temporary screen state, device preference, or account preference. Persist only what users reasonably expect to survive reopening.
- Test defaults for new users and invalid/stale stored settings.

## 7. Gestures, swipe actions, and direct manipulation

Gestures should reduce effort, not hide features.

- Use platform-supported Compose/Foundation/Material APIs where appropriate (for example, `SwipeToDismissBox` for compatible swipe-to-dismiss/update patterns) before writing custom pointer handling.
- Use logical `StartToEnd` / `EndToStart` directions and design for RTL. Do not hard-code physical left/right semantics as universal behavior.
- Keep gesture meaning consistent within the app and reveal a clear label/icon that explains the outcome.
- Use thresholds that account for layout and action risk. Do not treat one fixed percentage as correct for every row or device.
- Avoid irreversible deletion on an accidental swipe. Use reveal-then-tap, confirmation for material risk, or a real Undo path where feasible.
- Provide visible menu/action alternatives and Compose custom accessibility actions for important swipe/long-press behaviors.
- Avoid gesture conflicts with nested scrolling, carousels, drag handles, system Back, and selection mode. Disable or change conflicting gestures when selection mode is active.
- Use haptic feedback selectively for meaningful state transitions. Respect system settings and avoid repeated vibration during continuous movement.
- Drag-to-reorder needs a discoverable handle or explicit Reorder mode, clear drag feedback, stable identity, well-defined ordering rules, and durable persistence when the order is user-authored.
- Scrubbers/sliders should track touch responsively without fighting asynchronous domain updates. Keep transient drag position local; commit the final value at the correct interaction boundary and reconcile with the source of truth.

Important actions must have a non-gesture alternative. Read [references/ux-patterns-and-gestures.md](references/ux-patterns-and-gestures.md) before adding custom gesture logic.

## 8. Back navigation and transient UI precedence

Back should unwind the most local, visible interaction before leaving the screen.

A typical conceptual order is:

1. The topmost dialog, popup, or modal surface dismisses itself using its platform/component behavior.
2. An expanded sheet, drawer, or full-screen transient panel collapses/dismisses.
3. Active selection mode exits.
4. Expanded search/filter mode closes or returns to its prior state.
5. Inner tab/section history is unwound.
6. The navigation destination is popped; the system handles root-level Back.

This is a priority model, not a requirement to create one global BackHandler for every state. Material components often manage their own Back behavior. For custom Compose handling:

- Make each handler single-purpose and enabled only while its state is active.
- Understand Compose's nested callback ordering; avoid competing handlers that all consume Back.
- Keep handlers close to the state they own.
- Use current predictive-Back-compatible APIs and test the actual gesture as well as button Back.
- Do not intercept root Back unnecessarily or break system Back-to-home/cross-activity animations.
- Never attach business mutations to a Back callback simply to track analytics.

See [Android predictive Back guidance](https://developer.android.com/develop/ui/compose/system/predictive-back-setup) and [custom Back navigation](https://developer.android.com/guide/navigation/custom-back).

## 9. Feedback, Undo, and failure recovery

- Acknowledge user actions quickly and clearly.
- Use non-blocking feedback for actions that do not require a decision.
- Use snackbars with Undo/Retry only when the app can genuinely perform that recovery.
- Confirm only consequential, irreversible, privacy-sensitive, or expensive actions. Do not confirm every routine tap.
- Confirmation copy must name the action and its scope, such as "Delete 12 selected files?".
- For optimistic UI, update immediately only when the action is safe to reconcile. Preserve the prior state or a compensating operation so failures can roll back correctly.
- Avoid optimistic success for irreversible or externally consequential work unless the domain has an explicit pending/compensation design.
- Keep user input after recoverable errors. Distinguish validation, offline, permission, conflict, rate-limit, partial, and unexpected failures.
- Explain next steps in plain language. Do not report success before the source of truth confirms it.
- Protect against rapid repeated taps, duplicate submissions, stale responses, and concurrent mutations.

## 10. Visual design system: polished, distinctive, and useful

Visual design must support usability and product identity.

- Start with information hierarchy, real content, density, and task flow; then select color, type, shape, elevation, iconography, and motion.
- Inspect existing brand/design tokens and screenshots before changing them.
- Use semantic tokens for light/dark color roles, typography, spacing, shapes, elevation, and motion. Avoid raw one-off values scattered through feature code.
- Use Material 3 components as a foundation where they fit; do not accept defaults blindly or add expressive components just because they are new.
- Design light and dark as first-class themes. Tune dark surfaces and brand accents intentionally rather than mechanically inverting light colors.
- Dynamic color can be supported where product identity permits; do not let it erase essential brand or status meaning.
- Support font scaling and text wrapping; do not rely on fixed heights that clip content.
- Use a coherent icon family. Use labels alongside unfamiliar or ambiguous icons.
- Keep surfaces, borders, shadows, gradients, pills, and badges purposeful. Neither card-everything minimalism nor decoration-heavy maximalism is the goal.
- Use animation to communicate state and spatial continuity. Keep it brief, purposeful, interruptible, and respectful of reduced-motion expectations.
- Avoid fake metrics, decorative-only controls, gratuitous gradients/glows, arbitrary floating elements, and layouts copied from generic templates.

Read [references/design-tokens-and-audit.md](references/design-tokens-and-audit.md) for the design-system and pre-ship visual audit.

## 11. Adaptive layouts, accessibility, and Android conventions

- Design for available window size, not a device-name guess. Use current window size classes and adapt navigation, panes, grids, and information density as the window changes.
- Consider portrait, landscape, split-screen, fold/unfold, large screens, and resizable windows where the app supports them.
- Handle status/navigation bars, display cutouts, gesture insets, and IME/keyboard without obscuring content. Inspect the project's existing edge-to-edge setup before changing it.
- Use touch targets of at least 48dp where practical.
- Support TalkBack, logical focus order, semantic names/roles/states, keyboard and switch access, font scaling, and adequate contrast.
- Use `CustomAccessibilityAction` for important custom swipe/drag/long-press actions, paired with visible alternatives.
- Announce important selection and result state changes appropriately without overwhelming screen-reader users.
- Do not treat the web-focused `ui-accessibility-audit` skill as a substitute for native Compose accessibility semantics.

For large application audits, [mobile-android-council-audit](../mobile-android-council-audit/SKILL.md) provides a broader read-only architecture, lifecycle, performance, security, and QA review process.

## 12. Feature independence and modular implementation

Design features so their internal implementation can change without leaking into unrelated UI.

- Follow the app's existing architecture. Do not introduce multi-module Gradle, Clean Architecture layers, a global action registry, a DI framework, or feature flags merely for appearance.
- Keep reusable leaf composables stateless: immutable UI models in, explicit callbacks/events out. Do not pass ViewModels, repositories, navigation controllers, or long-lived Context objects into presentational components.
- Keep UI rendering, screen state ownership, domain rules, and persistence separated according to the project's scale and conventions.
- Use cohesive state slices (for example, content, selection, sort/filter, and active overlay) rather than one giant screen state with unrelated booleans. Avoid both a god state object and excessive fragmentation.
- Define clear ownership and one source of truth. Derive counters and action availability from underlying state rather than maintaining duplicated flags.
- Use typed action slots/contributions only when multiple independent features genuinely need to add actions to shared toolbars, overflow menus, swipe surfaces, or contextual bars.
- Keep feature registration explicit and typed. Presentation descriptors should have stable IDs, placement/group/order, availability, destructive metadata, and an event contract. Keep business execution in its owning feature/state holder; do not persist callbacks as domain state.
- A feature's optional failure or disabled capability should not blank the host screen. Hide or disable only the affected operation and explain unavailable states where useful.
- Removing a feature may require coordinated changes to registration, navigation, DI, storage schema/migrations, permissions, background work, dependencies, tests, and documentation. Do not promise zero edits; define and verify the removal boundary.
- Feature flags are useful for controlled rollout or runtime configuration, not a substitute for dependency isolation.
- Avoid premature abstractions. Make a component generic only when real variation or reuse justifies it.

Read [references/modular-ui-architecture.md](references/modular-ui-architecture.md) before designing cross-feature extension points or major feature boundaries.

## 13. Performance, polish, and reliability

- Keep blocking disk, network, and expensive CPU work off the main thread.
- Use lazy layouts for large/dynamic collections and stable, unique, Bundle-saveable keys; use content types for heterogeneous lazy content where applicable.
- Move expensive calculations out of composition or cache them only when appropriate. Do not optimize by guesswork.
- Avoid unnecessary recompositions, allocation churn, unbounded image/media memory, excessive observers, and repeated requests.
- Cancel obsolete work and handle lifecycle-aware collection and process recreation.
- Keep scrolling and gestures responsive while persistence/network work runs. Use loading/pending states and reconcile with authoritative data.
- Measure performance on representative devices and journeys when smoothness is in scope. Do not invent frame-rate, memory, battery, or startup measurements.
- Use performance tools and consider Baseline Profiles for critical journeys when the project benefits.

## 14. Learn from modern apps without copying them

Use mature products as pattern references when a relevant interaction is unclear: Google Photos for selection and bulk management; Gmail for item actions, swipe alternatives, and contextual organization; Spotify for libraries, queues, and persistent playback; Google Drive and Files for sorting, sharing, and file operations; Google Keep for lightweight organization.

Inspect current app versions and the actual flow where possible—not just screenshots. Record the user task, entry point, state change, action grouping, exit/Back/Undo behavior, accessibility alternative, and limitations. Distinguish observed behavior from inference. Adopt, adapt, or reject the underlying pattern based on the target app; never copy brand assets or distinctive layouts.

## 15. Implementation workflow

For a substantial UI or feature task:

1. **Recon:** inspect relevant screens, architecture, conventions, dependencies, state, routes, storage, tests, and current Git status.
2. **User need:** write the user problem, workflow, success criteria, and non-goals.
3. **Action map:** inventory primary, secondary, contextual, advanced, and destructive options.
4. **State/flow design:** define state transitions, selection and gesture behavior, Back precedence, persistence, feedback, failure and recovery.
5. **Critique:** ask whether each control is discoverable, useful, redundant, confusing, risky, inaccessible, or too expensive to maintain.
6. **Visual system:** reuse tokens; define component hierarchy and adaptive behavior for relevant window sizes and themes.
7. **Implement in a feature slice:** keep changes cohesive, decoupled, and scoped; do not mix unrelated dependency upgrades or refactors.
8. **Verify:** run focused tests/build/previews and relevant accessibility, lifecycle, regression, and device checks.
9. **Context and logs:** update the nearest project `CONTEXT.md` when present or create a concise one when the feature is substantial and the project benefits. Update `PLAN.md`/`CHANGELOG.md` only when tracked by project convention. Record what changed, invariants, routes/actions, state/persistence ownership, tests, and remaining work.
10. **Commit:** review the diff and create a coherent, buildable, revertible feature-slice commit. Use the repository's commit convention; keep a feature and unrelated redesign separate where practical.

Use [workflow-git-release](../workflow-git-release/SKILL.md) and [workflow-context-budget](../workflow-context-budget/SKILL.md) for detailed Git and handoff rules. Runtime UI telemetry is separate from engineering task logs; do not conflate them.

## 16. Verification and completion criteria

A screen/feature is complete only when relevant checks pass:

- User's primary task is clear and important options are discoverable.
- Menu/toolbar/item actions all perform real, correctly scoped operations.
- Multi-select, filters, sort, reorder, and gestures work together without contradictory states.
- Back unwinds local UI before navigation and remains compatible with predictive Back.
- Loading, empty, no-results, content, offline, permission, error, partial, pending, and Undo states are handled where relevant.
- Light/dark themes and adaptive layouts remain readable with long content and enlarged fonts.
- Touch targets, screen-reader semantics, gesture alternatives, and focus behavior are checked.
- State survives the lifecycle/persistence scenarios required by the feature.
- Optional features can be disabled/removed within the declared boundaries without breaking host functionality.
- Performance claims are backed by measurements, not visual impressions.
- Context, changelog/task logs, and commits accurately describe the final implementation.
- Tests/builds/previews are reported only if actually run; unverified behavior is listed explicitly.

See the three references for detailed interaction patterns, modular architecture, and visual/audit criteria.
