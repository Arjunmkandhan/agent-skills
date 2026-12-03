# Modern Android UX Patterns and Interaction Choreography

Use this reference with [mobile-android-ui-ux](../SKILL.md). Choose patterns from user intent, task frequency, consequence, discoverability, and accessibility. None of these patterns is mandatory for every screen.

## 1. Action placement and choice

| User need | Good starting point | Avoid |
|---|---|---|
| Main task | One clear primary action | Several equal-weight primary buttons |
| Frequent item action | Visible row/detail affordance | Hiding it deep in navigation |
| Less frequent screen action | Top app bar or section overflow | Putting every action permanently on screen |
| Item-specific action | Item overflow/context action | Applying a screen-level action to the wrong item |
| Rich set of related options | Modal bottom sheet | A cramped menu with long descriptions |
| High-consequence operation | Confirmation with scope/consequence | Accidental immediate mutation |
| Quick reversible operation | Direct action with a real Undo path | Confirmation fatigue |

An overflow menu is an affordance, not a mandatory component. Use it when meaningful secondary actions exist. Keep item and section scopes distinct.

Example section-level action candidates for a playlist, file collection, notes folder, or task list:
- View and organize: sort, filter, group, layout mode.
- Collection actions: select, share/export, refresh/sync, import when supported.
- Preferences: section settings, manage filters.
- Destructive: reset manual order, clear downloaded/cache data, delete section.

Only include options the product supports and users can understand. Use clear verb-object labels. Destructive actions should be visually differentiated and separated from routine actions.

## 2. Multi-select mode

A simple state model:

```text
NORMAL
  └─ long press or explicit Select action → SELECTING(1+)

SELECTING(n)
  ├─ tap unselected item → SELECTING(n+1)
  ├─ tap selected item → SELECTING(n-1)
  ├─ deselect final item → NORMAL
  ├─ Back / Close → NORMAL
  ├─ Select all → SELECTING(all eligible in declared scope)
  └─ bulk operation → progress/result → NORMAL or retained selection
```

Recommended behavior:
- Long-press is a convenient shortcut, not the only entry path. Provide "Select items" in a visible action/menu where collection management matters.
- Give immediate visual and haptic feedback when selection begins, but do not vibrate on every tap.
- Replace the regular app bar with a contextual bar: close, live count, one or two high-value actions, then overflow for less frequent actions.
- Put frequently used bulk actions in a thumb-reachable contextual area where appropriate.
- Tapping items while selecting toggles selection. Avoid accidental navigation.
- Use stable item IDs, never positions/indexes.
- Define whether selection survives scrolling, sorting, filtering, paging, refresh, and navigation.
- Make the selection scope explicit if hidden filtered items remain selected.
- Determine action availability from the selected items' capabilities.
- Confirm consequential bulk actions with an accurate item count and scope. Prefer Undo for reversible actions.
- Clear or retain selection after an operation intentionally; do not let it happen as an incidental side effect.

Example: selecting five media files might expose Share and Add to collection directly, while Move, Export, and Delete appear in overflow. A messaging app may prioritize Archive, Mark read, and Label instead. The correct actions depend on the user's job.

## 3. Section and item overflow menus

### Section overflow
Use for actions applying to the whole section. Candidates may include:
- Sort, grouping, and layout mode.
- Select items.
- Refresh/sync.
- Import/export/share the section.
- Section-specific settings.
- Reset order or delete section, separated from routine actions.

### Item overflow
Use for actions applying to one object:
- Open/details.
- Add to queue/favorites/collection.
- Rename/move/duplicate/share.
- Mark read/archive/pin/complete.
- Remove from current collection versus delete permanently, with clear distinction.

### Menu implementation decisions
- Use Material/Compose menu components for short immediate choices.
- Use a bottom sheet for longer option sets, nested choices, descriptions, or small forms.
- There is no fixed six-item cutoff. Judge by visual density, action complexity, and touch ergonomics.
- Keep menu state local to the appropriate screen/section. If multiple section menus can exist, ensure only the intended one is open.
- Use visible labels for unfamiliar actions and accessible names for icon-only triggers.
- Hide actions that are inapplicable; disable temporarily unavailable actions when that helps users understand the capability and explain why.

## 4. Search, filters, sort, grouping, and view modes

Keep distinct concepts distinct:

| Control | Meaning | Example |
|---|---|---|
| Search | Match a query | Search tracks by title/artist |
| Filter | Include items by condition | Only downloaded files |
| Sort | Computed ordering | Newest first |
| Group | Cluster into categories | Group by album |
| Manual order | User-defined sequence | Drag favorite items to top |
| View mode | Change presentation | List / grid / compact |

Design requirements:
- Display active state and provide a straightforward clear/reset path.
- Use labels users understand; avoid hidden toggles with changing meanings.
- Define sort direction and stable tie-breaking.
- Decide how manual order interacts with computed sort.
- Persist preferences only at the correct scope (screen, device, account).
- Preserve scroll position and selected item context where feasible.
- Define empty/no-results behavior and handle long filter labels.
- Do not create a horizontal chip bar just because a sample design uses one. It should solve a scanning or filtering problem and remain usable when many options exist.

## 5. Swipe actions

Use swipe for frequent, simple, single-item actions—not as the only place an important command exists.

- Follow app-level consistency but use logical `StartToEnd` / `EndToStart` directions so RTL layouts work.
- Use `SwipeToDismissBox` for supported dismiss/update patterns where it fits the Compose version and behavior.
- Reveal the action's label/icon before or during commitment. Users must understand what will happen.
- Choose thresholds based on content size, action risk, and platform behavior; do not reuse one arbitrary percentage everywhere.
- For destructive outcomes, use reveal-then-confirm or a real Undo/compensation path.
- Offer the equivalent action from an item menu or another accessible control.
- Disable or disambiguate swipe while multi-select, drag, horizontal paging, or nested scroll takes precedence.
- Use haptics sparingly at meaningful transitions, not continuously during drag.
- If the operation fails, restore or reconcile the item and tell the user what happened.

## 6. Drag-to-reorder and scrubbing

### Drag-to-reorder
- Use a dedicated drag handle or an explicit Reorder mode if long-press already selects items.
- Show drag state clearly (elevation/scale/tint only where it reinforces hierarchy); animate neighboring items predictably.
- Use stable IDs and define whether order is local, account-synced, or collection-specific.
- Persist the final order atomically or through a recoverable transaction.
- Handle interrupted drag, auto-scroll, filtered views, concurrent updates, and manual-vs-computed sorting.
- Provide accessible move-up/move-down actions or an equivalent accessible reorder control.

### Scrubbers and sliders
- Keep touch tracking responsive and visually attached to the finger.
- Separate transient drag progress from the authoritative playback/progress stream so incoming updates do not fight the gesture.
- Commit on drag end or at a deliberate update cadence appropriate to the domain.
- Support keyboard/assistive control and accessible value announcements.
- Avoid high-frequency logging or persistence for every pointer movement.

## 7. Back and transient UI state

Typical unwind order:
1. Topmost dialog/menu/modal surface dismisses through its own component behavior.
2. Expanded sheet, drawer, or full-screen transient panel.
3. Selection mode.
4. Search/filter mode.
5. Inner section/tab history.
6. Navigation stack; then operating system.

Implementation notes:
- Material components may already consume Back; do not duplicate their handling.
- For custom Compose state, use a single-purpose `BackHandler` or predictive-back callback enabled only while that state is active.
- Compose callback order follows the enabled nested handler stack; keep precedence intentional and tested.
- Do not install a root-level consuming handler unless the product genuinely needs it.
- Test gesture Back with predictive animation, button Back where available, and root Back-to-home.
- Do not put irreversible business logic in Back handling.

## 8. Persistent mini-surfaces and expanded task views

A compact persistent surface is useful when a task remains active while the user navigates elsewhere—for example, media playback, an active download, a recording, or a multi-step cart. It is not a universal requirement.

- Keep the mini-surface compact and informative: current item/task identity, meaningful progress/status, and a small number of high-value controls.
- Place it where it does not collide with the navigation bar, gesture insets, snackbars, or IME. Preserve the user's access to the app's main navigation.
- Tapping the mini-surface can expand to a full player/detail sheet or screen; an upward swipe may be an optional shortcut, not the only route.
- Define collapse, dismiss, Back, and navigation behavior. Do not lose the active task when the user changes destinations.
- Keep the mini and expanded views connected to the same state owner/source of truth. Avoid two independent playback/progress states.
- Do not keep a persistent strip visible after the task has ended or when it provides no useful action.
- Test small screens, landscape/large windows, keyboard visibility, accessibility, and system insets.

## 9. Feedback and failure patterns

| Situation | Helpful response |
|---|---|
| Immediate reversible action | State change + snackbar with real Undo |
| Slow operation | Progress/pending state, cancellation if supported |
| Refresh with existing content | Keep old content visible and mark refresh state |
| One item fails in batch | Per-item status/retry plus a summary |
| Permission unavailable | Explain why it is needed and offer a retry/alternative |
| Offline with cached data | Show cached data and a clear stale/offline indicator |
| No results | Explain current query/filter and provide clear/reset |
| Destructive permanent action | Confirmation naming action and affected count |

Optimistic UI is suitable when the operation can be safely rolled back or reconciled. Do not simulate success for irreversible operations or treat an unconfirmed network response as persisted truth.

## 10. Product-pattern inspection worksheet

When studying Google Photos, Gmail, Spotify, Drive, Keep, Files, or another product, record:
- Product/version/platform and date observed.
- User task and starting state.
- Entry control or gesture.
- Resulting UI/state transition.
- Actions and grouping shown.
- Back, cancel, exit, and Undo behavior.
- Accessibility alternative.
- Offline/partial failure behavior where observed.
- What to adopt, adapt, or reject and why.

Inspect current flows where possible; screenshots alone do not reveal interaction semantics. Distinguish what was actually observed from assumptions. Do not copy brand assets or distinctive visual layouts.
