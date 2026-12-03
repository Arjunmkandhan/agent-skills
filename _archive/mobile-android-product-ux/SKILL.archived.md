---
name: mobile-android-product-ux
description: Design and implement complete, discoverable, accessible Android product experiences with thoughtful actions, selection, menus, gestures, navigation, stateful interactions, and independently maintainable features.
---

# Archived: Android Product UX and Interaction Design

> This intermediate skill has been merged into [mobile-android-ui-ux](../../mobile-android-ui-ux/SKILL.md).

Build an app that is useful, predictable, and pleasant to operate—not merely attractive in a screenshot. Treat every screen as a collection of user goals, information, actions, states, and recovery paths. Pair this skill with [andriod-app-dev-modern-ui](../../mobile-modern-ui-andriod-app-dev/SKILL.archived.md) for visual direction and [mobile-android-compose](../mobile-android-compose/SKILL.md) for lifecycle-aware Compose architecture.

## 1. Product-first design

Before changing UI, understand the real job users came to complete.

- Identify user groups, the core jobs-to-be-done, frequent workflows, occasional workflows, and costly mistakes.
- Inspect the current app, navigation, feature set, domain model, existing design system, and user-facing terminology before proposing changes.
- Build a compact screen/flow map. Identify entry points, exits, dependencies, empty/error states, and where users can recover.
- Separate requirements into: essential for task completion, high-value convenience, advanced/rare, and explicitly out of scope.
- Do not invent features merely to fill menus. Every action must have a clear purpose, correct scope, and defined behavior.
- Prefer progressive disclosure: make common actions apparent and keep advanced actions available without crowding the main screen.
- Preserve familiar conventions unless evidence or the requested redesign justifies changing them.

Ask: "Can a first-time user discover the next useful action, and can a returning user complete the frequent task quickly?"

## 2. Action architecture and discoverability

For every screen and meaningful content item, create an action inventory before implementation.

Classify actions:
- **Primary:** the main task on the screen. Give it clear, stable prominence.
- **Secondary:** common supporting tasks, visible near the relevant content.
- **Contextual:** actions on a particular item or selection; place them with that item or in a contextual action surface.
- **Advanced/rare:** infrequent actions in an overflow menu or dedicated details surface.
- **Destructive:** delete, remove permanently, reset, overwrite, or other irreversible work; visually distinguish and confirm when the consequence is material.

### Top app bar and overflow

- Use the top app bar for navigation, screen identity, and a small number of high-value actions.
- Use a clearly labelled/accessible overflow affordance for less frequent screen-level actions.
- Populate overflow menus with meaningful actions, not duplicates of visible controls or arbitrary settings.
- Group related menu actions with spacing/dividers and use consistent icons where icons improve scanning. Use text labels; never rely on icons alone for unfamiliar actions.
- Order actions by frequency and task relevance. Separate destructive actions and place them away from routine operations.
- Include only actions valid in the current state. Disabled actions need a reason where the reason is not obvious.
- A menu item must invoke a real implemented operation, with confirmation/feedback as appropriate. Never add dead or placeholder menu entries.
- If an action set is long, contains explanations, or needs larger touch targets, consider a modal bottom sheet rather than an oversized dropdown. Do not use a sheet for every tiny menu.
- Keep item-level overflow actions near the item they affect; do not force the user to navigate to a detail screen for simple common operations.

### Action inventory example

For a playlist:
- Primary: play or resume.
- Secondary: shuffle, add songs, search within playlist.
- Item context: play next, add to queue, remove from playlist, view details.
- Playlist context: edit name/description, sort, share, download, manage collaborators (only if supported).
- Destructive: delete playlist, with clear explanation and recovery expectations.

This is an example of action classification, not a requirement that every app implement these actions.

## 3. Multi-select and contextual selection

Where users manage collections, files, messages, media, products, or records, assess whether multi-select is a natural workflow. Do not add it to controls or content where selection has no useful follow-up action.

A complete multi-select interaction should support:

1. Entry through a discoverable long press and, where appropriate, an explicit Select action in the screen/item menu.
2. A clear selected visual state (checkbox/check indicator, surface treatment, and semantics—not color alone).
3. A contextual top bar or action area showing the selected count, such as "3 selected".
4. A clear exit/done affordance and predictable Android Back behavior.
5. Select all, deselect all, and invert selection only when these operations make sense for the collection and are safe.
6. Bulk actions that are valid for every selected item, or clear partial-result handling where they are not.
7. Selection persistence while scrolling and during benign recomposition; stable item identity is required.
8. Correct selection behavior after filtering, sorting, paging, item removal, or data refresh.
9. Accessible alternatives to long press, with semantics and explicit controls available to screen-reader and switch users.
10. Tests for zero, one, many, all, and mixed-eligibility selections.

Design rules:
- Long press may enter selection mode; it must not trigger a destructive action.
- Tapping rows in selection mode should toggle selection rather than accidentally opening items.
- Keep selection count and available actions synchronized with current selection.
- Hide or disable actions that cannot apply. Explain partial operations before execution.
- When leaving the screen, define intentionally whether selection clears or restores. Do not let this be an accidental side effect.
- Avoid placing ten bulk actions in the top bar. Keep the highest-value actions visible and group the rest in overflow/bottom sheet.
- Confirm bulk destructive actions with the item count and consequence. For reversible actions, prefer a snackbar with Undo where feasible.
- Do not apply actions only to the visible page if the user reasonably expects all selected/filtered items; make scope explicit.

## 4. Swipe, drag, and gesture UX

Gestures should save effort, not hide essential functionality.

- Use platform-supported APIs/components where they match the interaction. For Compose, prefer Material/Foundation components such as `SwipeToDismissBox` for standard swipe-to-dismiss patterns before implementing raw pointer handling.
- Give each swipe direction one consistent meaning within a context. Avoid ambiguous left/right behavior.
- Reveal a clear action label and icon; communicate destructive versus non-destructive outcomes.
- Use thresholds and resistance that reduce accidental activation. Do not execute on a tiny incidental movement.
- For high-impact destructive actions, prefer reveal-then-tap or provide Undo; avoid immediate irreversible deletion on a casual swipe.
- Make gesture actions available from a visible overflow/context menu and to assistive technology through custom accessibility actions where appropriate.
- Avoid gesture conflicts with horizontal carousels, nested scrolling, system Back, edge navigation, and drag handles.
- Do not overload a row with tap, long press, horizontal swipe, vertical drag, and multiple hidden regions without clear priority.
- Drag-to-reorder needs a visible or discoverable handle, clear movement feedback, stable item identity, and a well-defined persisted order.
- Support keyboard/switch/screen-reader alternatives where the interaction is important.

Example: swiping an email to archive may be efficient, but the same archive action must also be available in the message menu for users who cannot or do not want to swipe.

## 5. Lists, collections, and content management

Lists are often the core of an app. Design them as efficient work surfaces.

- Use a row hierarchy that makes the item's identity, important metadata, and current status scannable.
- Make the whole row clickable only when opening the item is the expected primary action. Keep secondary controls independently tappable and avoid nested-click ambiguity.
- Use stable IDs/keys; never use list position as durable item identity.
- Add search when the collection size or user task justifies it. Define query scope, clear behavior, no-results state, and whether search is local or remote.
- Add filters only for meaningful attributes. Show active filter state and provide a simple clear/reset path.
- Add sorting when order matters to the task. Provide understandable sort names and direction, keep the current sort visible, and define deterministic tie-breaking.
- Add reordering only when manual order is meaningful. Do not combine manual order with automatic sorting without explaining precedence.
- Support pagination/large collections without losing selection or scroll context unexpectedly.
- Provide useful empty, loading, error, stale/offline, and partial-content states.
- Avoid card-per-row decoration when simple list rows communicate the content more clearly.

## 6. Sorting, filtering, and user preferences

Treat sort/filter controls as real features, not cosmetic toggles.

- Define the supported sort keys, direction, default, stable tie-breaker, and null/unknown-value behavior.
- Keep sort and filter state separate from transient dialog/menu visibility.
- Decide whether preferences are screen-local, account-level, or device-level based on user expectation.
- Persist only preferences that should survive reopening; use the app's established persistence layer (for example DataStore or repository-backed account settings).
- Apply changes consistently to the displayed data and any relevant background operations.
- Do not persist ephemeral state such as a one-time pressed menu, animation progress, or a transient snackbar.
- Provide a reset-to-default path when many preferences can accumulate.
- Test migration/default behavior for users with no saved preference and invalid/stale stored values.

## 7. Feedback, undo, confirmation, and error recovery

Every user action should have a clear outcome.

- Acknowledge immediate actions promptly with visual/state feedback.
- For long-running actions, show progress and allow cancellation when the operation supports it.
- Use snackbars/toasts inline with platform conventions; prefer actionable snackbars when Undo or Retry is meaningful.
- Prefer Undo for reversible operations such as archive, remove-from-list, or reorder when feasible.
- Confirm only consequential or hard-to-reverse actions. Do not create confirmation fatigue for routine actions.
- Confirmation copy must name the consequence and affected scope/count; avoid vague "Are you sure?" text.
- Preserve user input after recoverable failures.
- Distinguish validation errors, permission denial, offline state, unavailable content, and unexpected failures.
- Explain what the user can do next. Never silently swallow errors or claim success before persistence/provider confirmation.
- Ensure repeated taps cannot create duplicate work or conflicting mutations.

## 8. Navigation and screen structure

- Design primary navigation around the app's few most frequent top-level destinations. Use Material 3 navigation bar, rail, or drawer according to information architecture and available window size.
- Use tabs for sibling views within one destination, not unrelated product areas.
- Keep navigation labels clear. Icons supplement labels; they do not replace unfamiliar terms.
- Preserve expected Back behavior, restore meaningful scroll/form state, and avoid unexpected navigation after an action.
- Keep deep links and notifications aligned with the same destination/state model as in-app navigation.
- On large windows, adapt navigation and content layout rather than stretching a phone screen.
- Handle system bars, display cutouts, IME/keyboard, gesture insets, and edge-to-edge drawing deliberately.

## 9. Accessibility is part of the interaction model

Accessibility is not a final visual audit; it affects how actions are designed.

- Target at least 48dp touch areas where practical and avoid overlapping neighboring targets.
- Provide meaningful labels, roles, state descriptions, and custom actions for non-standard controls.
- Long press, swipe, drag, icon-only buttons, and color-coded states need equivalent accessible operation or explanation.
- Ensure selection count and state changes are announced at an appropriate cadence without overwhelming users.
- Preserve logical TalkBack traversal and focus after dialogs, menus, selection changes, and list updates.
- Support font scaling, contrast, reduced-motion expectations, keyboard navigation, and switch access.
- Avoid redundant content descriptions when visible text already names the control.
- Test complex custom components with TalkBack and Compose UI tests using semantic selectors.

## 10. Feature independence and modular implementation

A feature should be changeable without destabilizing unrelated parts of the app.

- Follow the actual project architecture. Do not impose Clean Architecture, multi-module Gradle, a new DI framework, or a state library for a small feature unless the benefits justify migration cost.
- Separate UI rendering, screen state, domain operations, persistence, and platform integration according to existing conventions.
- Keep feature-specific models, state reducers, events, and UI components cohesive. Expose narrow contracts rather than reaching into another feature's internals.
- Prefer one-way data flow: immutable state in, explicit user events out, state transitions owned by a predictable layer.
- Make reusable components reusable for a demonstrated second use; do not create premature universal frameworks.
- Avoid god ViewModels, giant composables, global mutable singletons, hidden cross-screen coupling, and duplicated business rules.
- A feature should have a defined enable/disable/remove boundary. Removing it should not leave dangling navigation routes, menu entries, database fields, listeners, jobs, permissions, or dependencies.
- Use feature flags only when rollout risk or product needs justify them. A flag is not a substitute for modular design.
- Keep public interfaces stable and evolve additively where other features depend on them.
- Define ownership of state and side effects. UI components should not independently write to multiple sources of truth.

## 11. Performance and smoothness

Perceived smoothness is a product requirement.

- Keep disk/network access and expensive transformations off the main thread.
- Use lazy containers for long collections and stable keys for dynamic items.
- Avoid unnecessary recompositions, object churn, and repeated expensive calculations in composition; measure before optimizing.
- Load images/media at appropriate sizes, cancel obsolete requests, and use placeholders that preserve layout.
- Avoid blocking transitions on nonessential remote operations. Reflect pending state and reconcile on completion.
- Make animations brief, purposeful, interruptible, and consistent. Avoid motion that delays task completion.
- Handle rapid taps, concurrent updates, list mutations during gestures, and process recreation.
- Measure jank, frame timing, startup, memory, and battery when performance is a stated concern; do not invent measurements from visual inspection.

## 12. Modern Android design references and learning from products

Use current Android platform guidance as the baseline, then inspect relevant mature products to learn interaction patterns. Product examples are references for patterns—not templates to clone.

Examples worth inspecting for relevant patterns:
- **Google Photos:** selection mode, bulk management, contextual edit/action surfaces.
- **Gmail:** item-level overflow, archive/snooze/label actions, swipe alternatives, clear selection mode.
- **Google Keep:** lightweight item actions, list management, labels, color organization.
- **Spotify:** playlist/library controls, queue actions, item context menus, playback persistence.
- **Files by Google:** multi-select, sorting, file actions, storage feedback.
- **Google Drive:** selection, sharing, move/organize flows, permission-aware actions.

When researching a reference app:
1. Use the current release and platform actually relevant to the task.
2. Inspect more than screenshots: navigate the flow, open menus, trigger selection, test Back, and inspect failure/empty states where possible.
3. Record the user problem, interaction pattern, why it works, limitations, and whether it suits the target app.
4. Do not copy brand assets, exact layouts, copy, or proprietary visual expression.
5. Distinguish observed behavior from assumptions. If the app/version cannot be inspected, state that limitation.

## 13. Feature planning and implementation workflow

For every substantial UX feature, use this sequence:

1. **Discover:** inspect project structure, screen entry points, state ownership, navigation, dependencies, tests, and existing patterns.
2. **Define:** write user story, acceptance criteria, action inventory, edge cases, persistence expectations, permissions, and failure behavior.
3. **Critique:** challenge the proposed interaction. Ask whether it is discoverable, redundant, overcomplicated, unsafe, inaccessible, or too expensive to maintain.
4. **Design:** map states and transitions before implementation. Include primary, secondary, empty, loading, error, disabled, selected, and destructive states as applicable.
5. **Implement independently:** keep the feature's code and interfaces cohesive; avoid unrelated refactors.
6. **Verify:** test behavior, lifecycle, accessibility, performance-sensitive paths, and integration with existing screens.
7. **Document:** update feature notes, architecture/context maps, changelog/task log, and known limitations according to repository conventions.
8. **Commit:** review the final diff and commit in a coherent, recoverable change.

For substantial changes, maintain a concise feature plan containing:
- Goal and non-goals.
- User stories and acceptance criteria.
- Affected paths and ownership.
- State model and event list.
- Persistence and migration implications.
- Dependency/API changes.
- Test plan and actual results.
- Risks, rollback/removal plan, and remaining work.

Do not add process files for tiny changes when they create more overhead than value.

## 14. Verification matrix

Select tests based on the feature. Do not treat an unchecked item as passed.

- **Actions:** every menu/toolbar/row action works; invalid actions are absent or disabled with explanation.
- **Selection:** enter/exit, count, select all, mixed eligibility, scroll, filter/sort, item deletion, Back.
- **Gestures:** thresholds, direction, cancellation, nested scroll, system Back conflict, accessible alternative, Undo.
- **Lists:** empty/large data, stable ordering, stable keys, refresh, pagination, long labels.
- **Persistence:** cold relaunch, process recreation, migration/defaults, offline/retry, concurrent updates.
- **Navigation:** Back stack, deep links, state restoration, adaptive layouts.
- **Accessibility:** touch targets, semantics, TalkBack traversal, font scale, keyboard/switch alternative, contrast.
- **Reliability:** rapid repeated taps, partial failures, cancellation, network loss, permission denial.
- **Performance:** scrolling and animation on representative lower- and higher-end devices.

## 15. Completion standard

Do not mark a UX feature complete because its main screen looks correct.

A feature is complete only when:
- Its user value and acceptance criteria are clear.
- All advertised actions have real behavior.
- Its state transitions, persistence, and failure behavior are defined.
- It is accessible without relying solely on gestures.
- It does not break adjacent features or navigation.
- Relevant tests/build checks were run and accurately reported.
- Documentation, context, logs, and Git state reflect the actual result.
- Unverified behavior and remaining limitations are explicit.
