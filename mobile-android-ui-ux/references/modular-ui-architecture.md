# Modular UI Architecture, Feature Boundaries, and Operational Hygiene

Use this reference with [mobile-android-ui-ux](../SKILL.md) when building features that have multiple states, shared action surfaces, persistence, or cross-screen dependencies.

## 1. Start with the smallest architecture that protects the feature

The goal is not maximum layering. The goal is clear ownership and limited blast radius.

A useful conceptual flow:

```text
Route / Screen
    ↓ immutable state + user events
Screen state owner (ViewModel or existing equivalent)
    ↓ domain operation / feature contract
Repository / data source abstraction
    ↓
Database, DataStore, network, platform API
```

- Keep presentational composables independent of repositories, ViewModels, navigation controllers, and business rules.
- Reusable leaf composables accept immutable models and callbacks.
- Keep feature-specific logic inside the owning feature.
- Use the app's current architecture; do not introduce extra layers unless they improve testability or isolate real change.
- Define one source of truth for durable data and explicit ownership for UI state and one-off effects.

## 2. State slices and contracts

Prefer cohesive state slices rather than one monolithic UI state or dozens of unrelated booleans.

Example conceptual slices:
- `contentState`: loading/content/empty/error/partial.
- `selectionState`: selected IDs, eligibility, selection scope.
- `organizationState`: search, sort, filters, group, layout mode.
- `transientUiState`: currently open menu, sheet, dialog, expanded search.
- `operationState`: pending actions, cancellation, partial result, Undo metadata.

Do not duplicate values that can be derived. For example, selection count should derive from selected IDs rather than be maintained independently.

Define events such as `SelectItem`, `ClearSelection`, `SortChanged`, `SwipeActionRequested`, `ReorderCommitted`, and `RetryFailedItem`. Keep one-off effects (navigation, system share sheet, permission launch, snackbar) distinct from durable render state.

## 3. Typed action contributions: use only when justified

A typed action-contribution pattern can decouple optional feature actions from a host toolbar/list. It is useful when several separately owned features need to contribute to common surfaces. It is unnecessary for a small screen with a fixed set of actions.

A conceptual descriptor:

```kotlin
enum class ActionPlacement {
    TOP_BAR,
    SECTION_OVERFLOW,
    ITEM_OVERFLOW,
    SELECTION_BAR,
    SWIPE_START,
    SWIPE_END
}

enum class ActionGroup {
    VIEW_AND_ORGANIZE,
    SECTION_TOOLS,
    PREFERENCES,
    DESTRUCTIVE
}

data class UiActionSpec(
    val id: String,
    val label: String,
    val placement: ActionPlacement,
    val group: ActionGroup,
    val priority: Int,
    val visible: Boolean,
    val enabled: Boolean,
    val destructive: Boolean
)
```

The UI renderer receives the action specification and dispatches a typed event to the owning screen/feature. Keep actual execution and authorization in the owning feature/state holder.

Guardrails:
- Stable, unique IDs; validate duplicate registrations in tests.
- Deterministic ordering and grouping.
- Availability comes from capability/state, not scattered null checks.
- Hide truly irrelevant options; disable unavailable actions when users benefit from knowing the capability exists.
- Keep destructive actions separated.
- Do not store callbacks in a database, saved state, or long-lived global registry.
- Do not let action renderers know about ViewModels, repositories, or navigation internals.
- Keep registration explicit and easy to remove.
- A direct slot parameter or plain list of typed actions may be simpler than a global registry; choose the least complex design that meets the extension requirement.

## 4. Feature package/module layout

Adapt to the project. One reasonable package layout for a substantial feature is:

```text
feature/<feature-name>/
├── ui/
│   ├── <Feature>Route.kt       # Navigation and state-owner wiring
│   ├── <Feature>Screen.kt      # Screen composition
│   ├── components/             # Stateless feature-specific composables
│   └── actions/                # Action specs/contribution, if needed
├── state/
│   ├── <Feature>UiState.kt
│   ├── <Feature>Event.kt
│   └── <Feature>Reducer.kt     # If reducer pattern is used
├── domain/                     # Only when domain rules warrant it
├── data/                       # Repository adapter if feature owns data
└── CONTEXT.md                  # For substantial feature contracts/invariants
```

Do not create every folder for a trivial feature. Use Gradle modules when ownership, build boundaries, dependency direction, team scale, or reuse justify their build/configuration cost. A package boundary may be enough.

## 5. Plug-and-play and safe removal

For each optional feature, document:
- Entry points, routes, navigation destinations, and deep links.
- Action contributions and gesture registration.
- State ownership and event contracts.
- Data tables/preferences and migrations.
- Permissions, background workers, receivers, services, and dependency SDKs.
- Tests, analytics/event instrumentation, and documentation.

A feature removal may require changes to several owners. Do not promise that deleting one directory alone is sufficient. The goal is an explicit, testable removal checklist and no dangling references.

Feature flags:
- Use for staged rollout, experimentation, emergency disablement, or runtime capability control.
- Keep defaults safe and test enabled/disabled behavior.
- Do not use a flag as a substitute for modular dependency boundaries.
- Avoid flags for every small UI component; they add branching and test combinations.

## 6. Failure isolation

- A failing optional action must not blank the host screen.
- Distinguish feature-unavailable from screen-unavailable.
- Catch and map failures at the boundary where they can be handled correctly.
- Preserve unrelated content when one request/item fails.
- Keep retries bounded and safe; use idempotency for repeated mutations where needed.
- Define cancellation and stale-response handling.
- Do not silently swallow errors or catch Throwable broadly to keep the screen rendering.

## 7. Structured UI event logging and privacy

Separate three different records:
1. **Engineering task/change log:** what files/features changed, tests run, commit IDs, known gaps.
2. **Runtime diagnostic logs:** errors and meaningful technical state transitions needed to debug failures.
3. **Product analytics:** aggregated user journey/feature usage, only when the product has a valid purpose, privacy policy, and consent/legal basis as applicable.

A lightweight `UiEventLogger` interface can be useful if the project already has logging/analytics infrastructure or the feature has a real diagnostic need.

Useful high-signal events may include:
- Screen/section state transition (loading to content/empty/error).
- Action ID invoked and outcome category.
- Bulk operation count (only if justified and privacy-safe).
- Gesture committed, cancelled, or rejected.
- Duration and redacted error category for a failed operation.
- Undo invoked and result.

Privacy/noise constraints:
- Never log raw user text, file names, full paths, tokens, message contents, media titles, credentials, or sensitive identifiers.
- Do not log every recomposition, frame, scroll delta, keystroke, or pointer update.
- Avoid collecting analytics solely to maximize time in app. Use events to improve task success, reliability, and user value.
- Prefer existing platform/project logging abstractions; do not add a telemetry SDK for a simple UI feature.
- Keep debug traces out of production or appropriately gated; apply retention and access controls.

## 8. CONTEXT.md, plans, and handoffs

When a project has a `CONTEXT.md`, update the nearest relevant one when feature behavior or contracts change. Update root context only when the app-wide architecture/navigation/capability map changes.

For a substantial feature, capture:
- User-visible purpose and entry points.
- Current/available actions, menu groups, and gesture meanings.
- State owner, source of truth, and persistence scope.
- Back/overlay precedence.
- Failure/retry/undo behavior and known edge cases.
- Relevant dependencies, migrations, and tests.
- Exact implementation status and next steps.

Update `PLAN.md` and `CHANGELOG.md` when the repository uses them. Do not create duplicate logs or large documents for a tiny change. Record actual progress; never mark incomplete work as done.

## 9. Git discipline and reversible delivery

- Inspect `git status`, current branch, upstream, and user changes before editing.
- Keep each feature slice cohesive and buildable. Include its state model, UI, registration, tests, and relevant context update in a reviewable commit where practical.
- Use a clear commit message following project convention (for example, `feat(ui-playlist): add contextual multi-select actions`).
- Do not mix unrelated redesign, dependency upgrades, formatting churn, or feature work into one commit.
- Verify the final diff and the exact commit that contains the change.
- Prefer revertable commits over history rewriting. Do not force-push or rewrite shared history without explicit instruction.
- Record build/test results from the final code state, not from an earlier intermediate state.

## 10. Independence review questions

Before merging a feature, ask:
- Can I change its UI without rewriting unrelated screens?
- Can the host still render if the optional capability is unavailable?
- Can the action registration be removed without leaving menu, swipe, or toolbar references?
- Are navigation, storage, permissions, background tasks, and dependencies accounted for in its removal path?
- Are boundaries testable without rendering the entire application?
- Is each abstraction solving an observed problem?
- Does the design add runtime, build, memory, or maintenance overhead that exceeds the value?
