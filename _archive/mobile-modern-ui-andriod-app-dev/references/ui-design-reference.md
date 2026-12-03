# Android UI Design Reference

This document is the detailed design reference for the archived `andriod-app-dev-modern-ui` skill. Use it when planning, designing, or implementing Android screens.

The objective is a distinctive, professional interface that feels designed for its product. These are guidelines, not a rigid template. Make deliberate choices and explain meaningful deviations.

## 1. Start with information architecture

Before styling, answer:

- What is the user's main goal on this screen?
- What information must be visible immediately?
- What is secondary and can be lower on the page?
- What is the primary action?
- What happens when there is no data, an error, or a long/large value?

A useful hierarchy is often:

1. Screen identity or context.
2. Most important information.
3. Main task or action.
4. Supporting information.
5. Secondary actions and details.

Do not force this exact order when the product's task requires another structure.

## 2. Visual identity: make intentional choices

Choose a small set of design decisions and apply them consistently:

- **Color character:** warm, cool, neutral, energetic, understated, or brand-led.
- **Typography character:** editorial, utilitarian, technical, friendly, or formal.
- **Shape language:** sharp, softly rounded, or expressive. Avoid rounding everything by default.
- **Surface language:** flat, subtly layered, outlined, or selectively elevated.
- **Icon language:** consistent stroke weight, fill treatment, and optical size.
- **Density:** compact for frequent workflows, relaxed for reading and discovery.

Distinctiveness comes from the combination of these choices, not from adding decoration.

## 3. Color system

Use semantic color roles. Suggested roles:

| Role | Purpose |
|---|---|
| `primary` | Main brand action and key emphasis |
| `onPrimary` | Content placed on primary |
| `secondary` | Supporting emphasis |
| `tertiary` | Limited additional accent |
| `background` | Main screen background |
| `surface` | Standard component surface |
| `surfaceVariant` | Subtle grouped or alternate surface |
| `onBackground` | Main content on background |
| `onSurface` | Main content on surfaces |
| `onSurfaceVariant` | Secondary content |
| `outline` | Borders and separators |
| `error` / `onError` | Error states |
| `success` | Positive status where needed |
| `warning` | Caution states where needed |

### Light theme

- Use a clear background/surface distinction without outlining every element.
- Keep primary text highly readable.
- Use muted tones for secondary information, not for essential instructions.
- Reserve strong accent colors for actions, selection, and meaningful emphasis.
- Avoid pure white everywhere if a subtle neutral tint better supports the product.

### Dark theme

- Do not mechanically invert light-mode colors.
- Prefer a carefully layered dark neutral palette over pure black for every surface, unless the product intentionally uses true black.
- Ensure secondary text remains readable.
- Reduce the visual intensity of large saturated surfaces.
- Check that borders, dividers, disabled controls, and selected states remain visible.
- Re-tune brand colors for dark backgrounds; the same hex value may not have the same perceived weight.

### Color discipline

- Use a limited palette with clear semantic roles.
- Do not use color as the only way to communicate status.
- Avoid rainbow dashboards and multiple competing accent colors.
- Check text contrast in both themes.
- Never invent a brand palette when the project already defines one.

## 4. Typography

Use a consistent type scale and hierarchy. Material 3 typography roles are a useful starting point:

- `display`: rare, large feature moments.
- `headline`: screen or section-level emphasis.
- `title`: app bars, cards, and grouped content.
- `body`: normal reading content.
- `label`: buttons, tabs, metadata, and compact supporting text.

Guidelines:
- Use a small number of weights and sizes.
- Use sentence case for most labels.
- Avoid making every heading bold or oversized.
- Keep body text comfortable to read.
- Use tabular numerals for values that need stable alignment, where appropriate.
- Support font scaling; do not assume users use the default font size.
- Allow labels to wrap or truncate intentionally. Do not let text collide with icons or controls.

## 5. Spacing, alignment, and geometry

Use a consistent spacing scale, typically based on 4 dp increments. A practical starting scale:

| Token | Example |
|---|---:|
| `space-1` | 4 dp |
| `space-2` | 8 dp |
| `space-3` | 12 dp |
| `space-4` | 16 dp |
| `space-5` | 20 dp |
| `space-6` | 24 dp |
| `space-8` | 32 dp |
| `space-10` | 40 dp |
| `space-12` | 48 dp |

These values are a starting point, not a requirement for every gap.

- Align related content to shared edges.
- Use larger spacing to separate groups and smaller spacing within groups.
- Avoid arbitrary one-off padding values.
- Keep important controls comfortably reachable.
- Use consistent horizontal screen margins, adjusting for window size and layout type.
- Avoid fixed heights when content can grow or accessibility settings can change text size.

### Shape and corner radius

Choose a small radius scale and use it consistently. For example:
- Small: compact controls and tags.
- Medium: inputs and standard containers.
- Large: prominent sheets or selected feature surfaces.

Do not put every element inside a pill or a large rounded rectangle. Use square or subtly rounded surfaces when that better suits the product.

## 6. Surfaces, borders, and elevation

- Use elevation to communicate layering, not to decorate.
- Prefer a small number of meaningful surface levels.
- Use borders when they clarify boundaries or interaction.
- Avoid putting every row inside its own card.
- Group related information through spacing, alignment, dividers, or a shared container.
- Use shadows sparingly and ensure they work in dark mode.
- Avoid glassmorphism and blur effects unless they are a deliberate, supported brand choice.

A useful test: if removing a card background does not reduce clarity, the content may not need to be in a card.

## 7. Layout patterns

Choose patterns based on the content and task:

- **Lists:** use clear row hierarchy, predictable separators, and appropriately sized touch targets.
- **Forms:** group related fields, label them clearly, show validation close to the field, and preserve entered values after errors.
- **Dashboards:** prioritize a small number of meaningful insights; do not turn every metric into a card.
- **Detail screens:** establish identity and key facts first, then supporting information and actions.
- **Settings:** use readable grouped rows, clear current values, and appropriate controls.
- **Onboarding:** communicate one idea at a time and make progress and exit paths clear.
- **Empty states:** explain why the area is empty and provide a useful next action when possible.
- **Loading states:** preserve layout stability and use placeholders only where they help users understand what is loading.
- **Error states:** explain what happened in plain language and provide a recovery action when possible.

Do not use a dashboard layout simply because it looks visually impressive.

## 8. Navigation

Use navigation that matches the app's information architecture:

- Bottom navigation is best for a small set of top-level destinations that users switch between frequently.
- Navigation rail or drawer may be more suitable for larger screens or more destinations.
- Tabs are for related views within the same context, not unrelated app sections.
- Use a clear back path and preserve expected Android navigation behavior.
- Do not add a bottom navigation bar to every screen automatically.
- Keep labels understandable and icons recognizable.
- Handle selected, unselected, and disabled states consistently.

## 9. Components and interaction states

Every interactive component should have clear states where relevant:

- Default.
- Pressed.
- Focused.
- Selected.
- Disabled.
- Loading.
- Error.
- Success.

### Buttons

- Use one visually dominant primary action per decision area.
- Use secondary and tertiary actions with lower visual weight.
- Make labels describe the action: "Save changes" is clearer than "Continue" when saving is the task.
- Avoid multiple competing filled buttons.
- Ensure buttons have comfortable touch areas.

### Text fields

- Provide persistent labels where needed; do not rely only on placeholder text.
- Show errors close to the relevant field.
- Make focus state obvious in both themes.
- Support keyboard types, IME actions, and sensible focus order.
- Ensure fields remain visible when the keyboard opens.

### Cards and list rows

- Use cards when content is a distinct unit or needs a separate interaction surface.
- Use plain rows for simple settings and navigation lists.
- Avoid nesting cards inside cards.
- Keep row actions discoverable and avoid making every row look like a button when it is not interactive.

### Icons

- Use one coherent icon family.
- Prefer vector icons over emoji.
- Pair unfamiliar icons with labels.
- Keep icon size and stroke/fill treatment consistent.
- Do not use decorative icons that add no meaning.

## 10. Android and Jetpack Compose implementation guidance

For native Android projects, prefer Kotlin and Jetpack Compose unless the project uses XML Views or the user requests them.

- Use Material 3 components as a foundation, not as an excuse to leave every screen at default styling.
- Define a central theme with light and dark `ColorScheme` values and a shared typography/shape system.
- Use semantic theme colors such as `MaterialTheme.colorScheme.surface` rather than hardcoded colors throughout the UI.
- Keep composables focused and reusable when reuse is meaningful.
- Hoist state to the appropriate owner; avoid putting business logic inside presentational composables.
- Use stable keys in lazy lists.
- Use `LazyColumn` or `LazyVerticalGrid` for large or dynamic collections rather than building a large static column.
- Use `WindowInsets` and edge-to-edge APIs appropriately; do not allow content to collide with system bars or display cutouts.
- Respect configuration changes and different window sizes.
- Provide Compose previews for representative screens and components in both themes.
- Follow the project's existing navigation and architecture conventions.
- Avoid adding libraries for effects that can be implemented cleanly with existing platform APIs.

### Responsive behavior

Consider:
- Compact phone widths.
- Larger phones.
- Landscape where the app supports it.
- Tablets and resizable windows.
- Split-screen and multi-window behavior where relevant.

Use adaptive layouts when content benefits from the extra width. Do not simply stretch a phone layout across a tablet.

## 11. Accessibility and usability

- Aim for touch targets around 48 dp where practical, following Android accessibility guidance.
- Provide meaningful content descriptions for informative images and icons.
- Do not add redundant descriptions to decorative elements.
- Ensure screen-reader focus order follows the visual and task hierarchy.
- Support font scaling and avoid clipped text.
- Maintain sufficient contrast in both themes.
- Do not communicate state through color alone.
- Provide clear focus indication for keyboard and switch-access users.
- Use understandable language and avoid unexplained abbreviations.

## 12. Motion and feedback

Motion should clarify cause and effect:
- Use short transitions for state changes.
- Keep navigation transitions predictable.
- Use progress indicators for operations that take time.
- Provide immediate feedback for important actions.
- Avoid constant animation, parallax, bouncing, and decorative motion.
- Respect reduced-motion and system accessibility expectations where applicable.

## 13. Avoiding generic AI-generated aesthetics

Treat this as a quality-control list.

Avoid by default:
- Purple-to-blue gradients as the universal accent.
- A giant gradient header followed by a grid of cards.
- Every section being wrapped in a rounded card.
- Excessive `RoundedCornerShape(24.dp)` or pill shapes everywhere.
- Floating action buttons without a strong primary-task reason.
- Decorative charts, fake data, and meaningless KPI tiles.
- Random icons, emoji, and inconsistent icon weights.
- Excessive glass, blur, glow, and neon effects.
- Large empty hero areas that waste useful screen space.
- Repeated identical layouts across screens with different information needs.
- Overly verbose headings and marketing copy inside utility screens.

Instead:
- Let content determine the layout.
- Use typography and alignment to create hierarchy.
- Give important actions clear but restrained emphasis.
- Use whitespace intentionally.
- Keep components visually related without making them identical.
- Use realistic sample content and meaningful labels.
- Make each screen feel like part of one product, not a collection of unrelated templates.

## 14. Design review checklist

Before considering a screen complete, verify:

- [ ] The primary user task is obvious.
- [ ] Information hierarchy is clear.
- [ ] The layout fits the product rather than a generic template.
- [ ] Light theme is complete and readable.
- [ ] Dark theme is intentionally designed and readable.
- [ ] Colors are semantic and consistent.
- [ ] Typography and spacing are consistent.
- [ ] Cards, borders, and shadows are used only when useful.
- [ ] Interactive states are defined.
- [ ] Content adapts to long text and different data.
- [ ] Small and large screen layouts are considered.
- [ ] System bars, insets, and keyboard behavior are handled.
- [ ] Touch targets and screen-reader semantics are considered.
- [ ] No fake metrics or decorative elements obscure the task.
- [ ] The implementation follows the existing project conventions.
- [ ] Build and preview checks are reported accurately.

## 15. Example of design judgment

**Generic approach:** A finance app home screen with a purple gradient banner, four identical statistic cards, a random illustration, and several floating pills.

**More considered approach:** A clear account balance near the top, one primary action row for common tasks, a compact recent-activity list with readable merchant names and aligned amounts, and a restrained accent color used for important states. Light and dark themes share the same hierarchy but use separately tuned surfaces and contrast.

The second approach is not automatically right for every finance app. It demonstrates the principle: solve the user's task first, then apply visual identity with restraint.
