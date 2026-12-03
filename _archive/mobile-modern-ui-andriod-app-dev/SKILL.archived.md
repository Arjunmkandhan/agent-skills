---
name: andriod-app-dev-modern-ui
description: Design and implement polished, distinctive, production-ready Android app interfaces with Kotlin and Jetpack Compose. Creates cohesive light and dark themes, thoughtful layouts, reusable components, and platform-native experiences while avoiding generic AI-generated visual patterns.
---

# Archived: Android App Modern UI

> This historical skill has been superseded by [mobile-android-ui-ux](../../mobile-android-ui-ux/SKILL.md).

Create Android interfaces that feel intentionally designed by an experienced product design team. The goal is not to make every screen flashy or visually complex. The goal is to make each screen clear, distinctive, trustworthy, usable, and consistent.

## Core principles

1. **Design for the product, not for a template.** Understand the app's purpose, users, primary tasks, and content before choosing a layout.
2. **Prefer clarity over decoration.** Every visual element must communicate hierarchy, state, grouping, or action.
3. **Use restraint.** Avoid gratuitous gradients, glassmorphism, glowing borders, oversized rounded cards, decorative blobs, and excessive shadows.
4. **Create a recognizable visual identity.** Choose a deliberate color system, type scale, spacing rhythm, icon style, and component language. Do not make every app look the same.
5. **Be Android-native.** Respect platform conventions, system bars, navigation, gestures, accessibility, and Material 3 where appropriate.
6. **Support light and dark themes as first-class experiences.** Never treat dark mode as a simple inversion of light mode.
7. **Design for real content.** Use believable labels, realistic data lengths, empty states, loading states, errors, and edge cases. Avoid placeholder-heavy mockups.
8. **Build reusable systems.** Prefer coherent theme tokens and composable components over one-off styling.

## Workflow

### 1. Understand the screen

Before implementation, identify:
- The app's purpose and target users.
- The screen's primary task and most important action.
- The content hierarchy and expected information density.
- Whether the screen is part of an existing app or a new product.
- Any existing design system, navigation structure, or code conventions.

If essential context is missing, ask only the smallest number of questions needed. Otherwise, make sensible assumptions and state them briefly.

### 2. Inspect the project before changing it

When working in an existing repository:
- Inspect the project structure, Gradle configuration, dependencies, theme setup, navigation, and existing components.
- Identify whether the project uses Jetpack Compose, Views/XML, or a hybrid.
- Follow the existing architecture and naming conventions.
- Reuse existing dependencies and components when suitable.
- Do not replace working project structure or introduce a new architecture just to style one screen.
- Do not assume a dependency is installed. Check before using it.

For new native Android work, prefer Kotlin and Jetpack Compose unless the user requests XML Views or the project clearly uses them.

### 3. Establish the visual direction

Choose a visual direction that fits the product's purpose. Examples include:
- Editorial and content-focused.
- Calm productivity.
- Financial and data-dense.
- Utility-first.
- Lifestyle and commerce.
- Professional enterprise.
- Playful, but controlled.

Define the direction through concrete decisions: palette, typography, spacing, surfaces, shape language, icon treatment, and navigation. Avoid vague descriptions such as "make it modern".

### 4. Define the design system

Use the reference document at [references/ui-design-reference.md](references/ui-design-reference.md) for detailed guidance.

At minimum, define:
- Semantic color roles for light and dark themes.
- Typography roles and hierarchy.
- Spacing scale.
- Corner-radius scale.
- Elevation and surface treatment.
- Component states.
- Navigation and system-bar behavior.

Use semantic tokens rather than scattering raw color values throughout the UI.

### 5. Design and implement

- Establish hierarchy before adding decoration.
- Put the primary task and important information where users can find them quickly.
- Use consistent alignment, spacing, and component behavior.
- Prefer simple layouts that adapt to content over rigid, screenshot-specific positioning.
- Use Material 3 components when they fit, but customize them coherently instead of accepting every default.
- Keep composables small and reusable when reuse improves maintainability.
- Hoist state appropriately and keep UI state separate from business logic.
- Use previews for important screens and components, including light and dark variants.
- Include sensible system-bar, status-bar, navigation-bar, and edge-to-edge handling.

### 6. Implement both themes

Every screen must work in light and dark mode.

- Define light and dark semantic palettes.
- Use theme-aware colors throughout the component tree.
- Check text, icons, dividers, borders, input fields, disabled states, and overlays in both themes.
- Avoid hardcoded colors inside individual composables when a semantic theme token exists.
- Do not simply make every dark surface pure black. Use a deliberate surface hierarchy.
- Preserve brand identity and sufficient contrast in both modes.
- Respect system theme settings unless the product has an explicit theme-selection experience.

### 7. Validate the result

Review the screen at minimum for:
- Visual hierarchy and consistency.
- Light and dark theme correctness.
- Small and large screen behavior.
- Long text, large numbers, and empty content.
- Loading, error, disabled, selected, and pressed states where relevant.
- Keyboard visibility and text-field behavior.
- Scroll behavior and system insets.
- Accessibility semantics, contrast, and touch target sizes.
- Build errors, preview errors, and obvious runtime issues.

Do not claim the UI was tested or built unless the relevant checks were actually run.

## Anti-AI design rules

Avoid these common generic patterns unless the product's brand genuinely calls for them:
- A gradient hero banner at the top of every screen.
- A grid of identical rounded cards for unrelated content.
- Excessive pills, badges, chips, and floating elements.
- Random decorative circles, blobs, glows, or blurred backgrounds.
- Using purple/blue gradients as a default "modern" palette.
- Huge headings that push useful content below the fold.
- Repeated use of the same card layout for every section.
- Overuse of shadows, borders, and large corner radii.
- Fake metrics, meaningless charts, and decorative statistics.
- Emoji used as a substitute for a coherent icon system.
- Every action styled as a filled primary button.
- Unnecessary bottom navigation items or floating action buttons.

A polished screen can be visually quiet. Use contrast, typography, alignment, proportion, whitespace, and meaningful content to create quality.

## Output expectations

When asked to design or implement a screen:
1. Briefly state the design direction and key assumptions.
2. Produce the actual design or implementation requested—not just a list of suggestions.
3. Include light and dark theme support.
4. Reuse project conventions and explain any important new components or dependencies.
5. Mention any unimplemented states or limitations honestly.
6. If the user asks for code, provide complete, coherent code that fits the inspected project rather than disconnected snippets.

When asked for a design concept without a codebase, provide a clear screen structure, component hierarchy, theme tokens, interaction states, and implementation-ready Compose guidance.

## Reference

Read [references/ui-design-reference.md](references/ui-design-reference.md) whenever making visual design decisions or implementing a screen. It contains the detailed visual quality bar, theme guidance, component patterns, and review checklist.
