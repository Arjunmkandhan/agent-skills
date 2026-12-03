# Android Interaction Pattern Reference

This reference complements [archived mobile-android-product-ux](../SKILL.archived.md). Choose patterns based on user intent, frequency, risk, and platform conventions. No pattern is mandatory merely because it exists.

## 1. Action placement decision

| User need | Recommended starting point | Avoid |
|---|---|---|
| Main task for this screen | One prominent primary action | Several competing primary buttons |
| Frequent action on an item | Visible row/detail action | Hiding it three levels deep |
| Less frequent screen action | Top app bar overflow | Putting every possible action in the toolbar |
| Item-specific action | Item overflow/context menu | Requiring a detail-screen detour |
| Long list of related actions | Modal bottom sheet | Tiny, cramped dropdown with paragraphs |
| Consequential destructive action | Confirmation with scope and consequence | Accidental one-swipe permanent deletion |
| Quick reversible action | Direct action plus Undo | Unnecessary confirmation dialog |

Menus should contain a useful, finite set of actions. Use separators or headings when they clarify genuinely different groups; avoid visual noise.

## 2. Multi-select state model

A simple state model can be represented as:

```text
NORMAL
  └─ long press / Select action → SELECTING(1+)

SELECTING(n)
  ├─ tap unselected item → SELECTING(n+1)
  ├─ tap selected item → SELECTING(n-1)
  ├─ clear final item → NORMAL
  ├─ Back / Done → NORMAL
  ├─ Select all → SELECTING(all eligible)
  └─ bulk operation → progress/result → NORMAL or remaining selection
```

Define behavior for selection after filters change. Common policies:
- **Selection scoped to current visible query:** changing filters clears selection with clear feedback.
- **Selection retained across filters:** selected count may include hidden items; the UI must make that scope explicit.

Do not silently mix these policies. Use item IDs, not positions.

Example contextual toolbar:
- Leading: Close/Back.
- Title: "4 selected".
- High-value action: Share or Add to collection (domain dependent).
- Overflow: less frequent valid bulk actions.
- Content: selected rows with clear check state.

Selection is not just a checkbox overlay. It changes what a tap means, which actions are available, how Back behaves, and what scope a bulk action affects.

## 3. Menus, sheets, dialogs, and snackbars

### Overflow menu
Use for a compact list of quick, short actions. Include text labels. Keep destructive actions separated and visually differentiated.

### Modal bottom sheet
Use when the user needs a longer action list, descriptions, a small form, or a secondary surface that benefits from more room. Keep the most important options visible initially; support swipe dismissal and explicit close behavior where needed.

### Dialog
Use for a focused decision or consequential confirmation. State the outcome in the title/body; label buttons with the actual decision ("Delete playlist", "Keep playlist") rather than generic "Yes/No".

### Snackbar
Use for brief result feedback. Add Undo/Retry only if the app can truly perform it. Do not show a success snackbar before the operation has succeeded.

## 4. Swipe and drag patterns

| Pattern | Good fit | Guardrails |
|---|---|---|
| Swipe to reveal action | Archive, mark read, pin, complete | Show action meaning; offer equivalent menu path |
| Swipe-to-dismiss | Dismissible task/message | Use a clear threshold and accessible custom action |
| Drag to reorder | User-defined priority/order | Handle affordance, stable IDs, persist final order |
| Swipe between sibling pages | Related tabs/content | Do not conflict with system Back or horizontal item gestures |

A swipe gesture must not be the only route to an important action. For high-impact operations, reveal the action before committing or provide a reliable Undo path.

## 5. Sorting, filtering, and ordering

Keep these concepts distinct:
- **Sort:** computed order by a field (name, date, size, duration).
- **Filter:** hide items that do not match criteria.
- **Manual order:** user-authored ordering, often via drag-and-drop.
- **Search:** query-based narrowing of content.

A clear control should show the current mode. Example: "Sort by: Recently added · Newest first". Avoid a toggle whose meaning changes depending on hidden context.

Define stable tie-breaking, empty results, reset behavior, persistence scope, and interaction with manual order.

## 6. State and event ownership

For Compose screens, separate:
- Renderable state: immutable data for the current screen.
- User events: explicit intents such as SelectItem, ClearSelection, SortChanged, SwipeActionRequested.
- One-off effects: navigation, permission launch, snackbar, or external share sheet.
- Durable state: domain records and preferences stored in the correct repository.

Keep one source of truth. Derive selection count and available bulk actions from selected IDs and current item capabilities rather than maintaining duplicated counters/flags.

## 7. Accessibility equivalents

| Touch interaction | Provide an equivalent |
|---|---|
| Long press to select | Visible Select action / accessible custom action |
| Swipe to archive/delete | Item overflow action / custom accessibility action |
| Drag to reorder | Move up/down actions or an accessible reorder control |
| Icon-only overflow | Content description that names the control |
| Selection state | Semantic selected/checked state and count announcement |

Check Compose semantics and TalkBack traversal. Custom gesture handling should expose semantic custom actions and avoid hiding the underlying item's identity.

## 8. Product reference inspection worksheet

When examining Google Photos, Gmail, Spotify, Drive, Keep, Files, or another product, record:

- Product, app version/platform, and date inspected.
- User task and starting screen.
- Entry gesture/control.
- Resulting visual/state change.
- Actions available and their grouping.
- Exit, Back, cancellation, and undo behavior.
- Accessibility alternative.
- Edge cases observed.
- Pattern to adopt, adapt, or reject, with rationale.

Do not infer behavior solely from a screenshot. Do not copy product branding or exact layouts.
