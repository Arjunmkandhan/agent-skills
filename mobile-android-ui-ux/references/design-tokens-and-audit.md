# Android Visual Tokens, Adaptive Layouts, Accessibility, and UX Audit

Use this reference with [mobile-android-ui-ux](../SKILL.md) to create polished screens that remain useful, readable, and consistent under real device and user conditions.

## 1. Information architecture before styling

Answer these questions before choosing components:
- What is the user's main goal?
- What must be visible immediately?
- What can be secondary or progressively disclosed?
- What is the primary action?
- Which contextual or advanced options are useful?
- What happens when data is empty, loading, stale, partially available, or too large?
- How do search, filters, selection, sorting, and navigation change what a tap means?

A common hierarchy is screen identity/context, key information, primary task, supporting information, and secondary options. Adjust it to the real task. Do not use a dashboard or hero panel just because it looks impressive.

## 2. Visual identity and restraint

Choose a deliberate visual language based on product and audience:
- Color character: warm, cool, neutral, energetic, calm, brand-led.
- Typography: editorial, utilitarian, technical, friendly, formal.
- Shape: sharp, subtly rounded, or expressive.
- Surface: flat, outlined, layered, or selectively elevated.
- Iconography: consistent family, size, stroke/fill, and alignment.
- Density: compact for frequent management workflows; more relaxed for reading/discovery.

Distinctiveness comes from consistent, purposeful decisions—not adding decoration to every component.

A polished UI need not be visually empty. Do not confuse visual restraint with hiding functionality. Place useful features in clear contextual action surfaces while keeping the default screen easy to scan.

## 3. Semantic theme tokens

Prefer the existing app theme and semantic tokens. Avoid scattered raw colors, sizes, and shapes inside feature composables.

### Color roles

Use semantic roles appropriate to the active Material version/design system:
- Primary/on-primary.
- Secondary/on-secondary and tertiary when meaningful.
- Background/on-background.
- Surface/on-surface and relevant surface-container levels.
- Surface variant/on-surface variant.
- Outline/outline variant.
- Error/on-error.
- Success/warning roles only where the product defines and needs them.

Guidelines:
- Keep foreground/background combinations readable.
- Do not use color alone to communicate success, failure, selection, or status.
- Keep brand identity and status colors distinct.
- Tune light and dark schemes separately.
- Use dynamic color when it supports the product; allow a fixed brand scheme when consistency/identity requires it.
- Do not hardcode example dark hex values such as a palette recipe into every app.

### Typography

Use the project's typography system or Material typography roles as a starting point:
- Display/headline for rare high-level emphasis.
- Title for screen/section/component identity.
- Body for reading and supporting text.
- Label for controls, tabs, chips, and metadata.

Use a restrained scale and consistent weights. Support system font scaling, wrapping, and locale-specific text. Keep important text readable; avoid making all headings large/bold. Use tabular numerals when live values (timers, durations, counters) benefit from stable alignment.

### Spacing, shape, and surfaces

- Use a deliberate spacing scale, often based on 4dp increments, while allowing content-specific exceptions.
- Align related content to shared edges; use spacing to communicate grouping.
- Define a small shape scale, but do not round every item into a pill/card.
- Use elevation to communicate layering, not decorate.
- Prefer spacing, dividers, and grouped surfaces when they explain hierarchy better than individual cards.
- Avoid nesting cards inside cards without a clear information relationship.
- Avoid fixed heights when content, font scale, or localization can vary.

## 4. Light and dark themes

Treat both as full experiences:
- Define semantic light and dark schemes.
- Check text, icons, images, borders, dividers, selection, disabled controls, menus, dialogs, sheets, and status/navigation bars in both themes.
- Do not simply invert colors or set every surface to pure black.
- Retune saturated accents for dark backgrounds.
- Preserve legibility for secondary text and hints.
- Respect system theme setting unless the app offers an explicit preference.
- Check screenshots/previews with real content, not just color swatches.

## 5. Component and layout patterns

Choose components based on content and task:
- **Lists:** consistent row hierarchy, stable separators, sufficiently sized actions, visible item identity.
- **Cards:** use only when content is a meaningful grouped unit or distinct interaction surface.
- **Forms:** persistent labels, grouped fields, inline validation, keyboard/IME type, focus order, preserve inputs on error.
- **Settings:** grouped rows, current values, appropriate controls, concise explanations.
- **Onboarding:** one idea at a time, honest value explanation, progress and skip/exit path.
- **Empty states:** explain why there is no content and offer a relevant next action.
- **Loading:** preserve layout stability; use skeletons only when useful.
- **Error states:** plain-language cause/category, recovery action, preserved user work.
- **Dashboards:** a few meaningful insights, not decorative metrics.
- **Menus/sheets:** concise labels, logical grouping, clear close/Back behavior.

Avoid one universal card layout for unrelated screens. Let content determine composition.

## 6. Navigation and responsive/adaptive layout

Use navigation patterns that fit the information architecture:
- Bottom navigation for a small set of frequent top-level destinations.
- Navigation rail/drawer for wider windows or more destinations when appropriate.
- Tabs for sibling content inside one context, not unrelated destinations.
- Preserve understandable labels and selected states.
- Provide expected Back and deep-link behavior.

Use available window size rather than `isTablet` checks. Current Android window size classes include compact, medium, expanded, large, and extra-large widths. Width and height classes are separate and can change while the app is running due to resizing, split screen, rotation, and folding.

Typical current width breakpoints are compact below 600dp, medium 600–840dp, expanded 840–1200dp, large 1200–1600dp, and extra-large 1600dp or wider. Verify the current official guidance and the exact adaptive library version before depending on a specific API.

Adapt layouts intentionally:
- Compact: prioritize a single clear task flow and reachable controls.
- Medium: use extra space for supporting content or a useful two-pane arrangement.
- Expanded/large: consider list-detail, supporting panes, navigation rail, or more columns.
- Compact height: avoid tall hero regions and preserve access to key actions.
- Foldables/resizable: respond to changing window size and hinge/posture where the app supports them.

Do not stretch a phone UI across a large display without reconsidering information density and navigation.

## 7. System bars, edge-to-edge, and keyboard

- Inspect the project's existing edge-to-edge implementation before modifying it.
- Account for status/navigation bars, cutouts, gesture navigation, IME, and display/window insets.
- Avoid both missing insets and double-applying padding.
- Keep snackbars, bottom actions, sheets, mini-players, and text fields clear of system navigation and keyboard.
- Test with gesture and three-button navigation where supported.
- Follow current Android behavior and target SDK requirements rather than copying a deprecated setup.

## 8. Motion and tactile feedback

- Use motion to communicate state change, hierarchy, continuity, and cause/effect.
- Keep transitions purposeful, quick, and interruptible.
- Avoid animations that delay user tasks or run continuously without value.
- Respect reduced-motion and system accessibility settings.
- Use haptics for a small number of meaningful events; do not vibrate continuously during drag or every list interaction.
- Avoid parallax, spring overshoot, or complex transitions unless they support the product interaction.

## 9. Accessibility and inclusive interaction

- Aim for at least 48dp touch targets where practical.
- Provide clear labels, roles, selected/checked states, value/state descriptions, and logical screen-reader traversal.
- Use Compose built-in semantics where possible; add custom semantics/actions for custom controls and gestures.
- Long-press, swipe, drag, and icon-only interactions need a visible or semantic alternative.
- Ensure dialog/menu/sheet open and close behavior returns focus sensibly.
- Avoid duplicate announcements when visible text already names an action.
- Support large font scale, wrapping, localization, high contrast, keyboard navigation, and switch access.
- Do not communicate state by color alone.
- Review contrast against the applicable accessibility standard. For WCAG text criteria where applicable, normal text generally needs 4.5:1 and large text 3:1; check non-text controls and focus indicators separately rather than applying one number to everything.
- Test real TalkBack flows for complex selection, custom actions, sheets, and reordered lists.

## 10. Performance-aware visual implementation

- Use stable unique keys for dynamic lazy lists; never use list index as stable identity.
- Supply content types for heterogeneous lazy content where applicable.
- Keep expensive sorting/filtering/calculation out of frequently recomposed code; cache only when profiling or cost justifies it.
- Defer rapidly changing state reads and use derived state where it reduces unnecessary recomposition.
- Avoid backward writes to Compose state during composition.
- Load images/media at appropriate sizes and cancel obsolete work.
- Keep animation and pointer movement off expensive main-thread operations.
- Measure frame performance, startup, memory, and battery when necessary; visual inspection alone is not a performance measurement.

## 11. Avoid generic or low-utility design

Avoid by default:
- Purple-blue gradient headers as the universal definition of "modern".
- Every row wrapped in an identical rounded card.
- Decorative charts, fake metrics, or meaningless badges.
- Huge hero headings that hide the user's actual content.
- Excessive pills, chips, floating controls, borders, shadows, and blur.
- Emoji as a replacement for a coherent icon system.
- Every action using the strongest filled button style.
- Bottom navigation/FAB added without a task-based reason.
- Repeated animations that consume attention or battery.
- Over-minimal screens that hide important actions and force unnecessary navigation.

Instead, combine clear hierarchy with useful, contextual options. Make the default path simple and frequent advanced paths discoverable.

## 12. Pre-ship visual and UX audit

- [ ] The screen supports a clear user goal and sensible defaults.
- [ ] Important options are discoverable without relying on hidden gestures.
- [ ] Primary, secondary, contextual, advanced, and destructive actions have appropriate placement.
- [ ] No dead menu items, misleading controls, or unexplained disabled states remain.
- [ ] Multi-select and bulk operations have clear scope, count, Back, and failure behavior where applicable.
- [ ] Search, filters, sort, grouping, layout, and manual order do not conflict.
- [ ] Swipe/drag actions have accessible alternatives and safe thresholds.
- [ ] Loading, empty, no-results, offline, partial, error, pending, and Undo states exist where relevant.
- [ ] Light and dark themes are intentionally designed.
- [ ] Type, spacing, shapes, elevation, and iconography are consistent.
- [ ] Long text, localization, font scaling, and dynamic content do not clip.
- [ ] Insets, keyboard, system bars, and Back/predictive Back are handled.
- [ ] Compact, medium, and expanded layouts are considered as applicable.
- [ ] Touch target, TalkBack semantics, keyboard/switch interaction, and contrast are checked.
- [ ] Components follow actual project conventions and avoid unnecessary abstraction.
- [ ] Performance claims are supported by build/runtime/benchmark evidence where applicable.
- [ ] Remaining limitations and verification gaps are reported honestly.

## 13. Official Android references

Check the current documentation and exact library/API versions for each project:

- [Material Design for Android](https://developer.android.com/design/ui/mobile)
- [Jetpack Compose architecture](https://developer.android.com/develop/ui/compose/architecture)
- [Compose semantics and accessibility](https://developer.android.com/develop/ui/compose/accessibility/semantics)
- [Compose accessibility codelab and touch targets](https://developer.android.com/codelabs/jetpack-compose-accessibility)
- [Compose swipe-to-dismiss/update](https://developer.android.com/develop/ui/compose/touch-input/user-interactions/swipe-to-dismiss)
- [Window size classes](https://developer.android.com/develop/adaptive-apps/guides/use-window-size-classes)
- [Predictive Back for Compose](https://developer.android.com/develop/ui/compose/system/predictive-back-setup)
- [Compose performance](https://developer.android.com/develop/ui/compose/performance)
- [Compose performance best practices](https://developer.android.com/develop/ui/compose/performance/bestpractices)
