# Interface review checklist

## Accessibility
- Semantic native controls, accessible names, labels and error associations.
- Full keyboard operation, visible focus, logical focus order and focus restoration.
- Contrast, zoom/reflow, reduced motion and non-color state communication.
- Screen-reader announcements for meaningful asynchronous state changes.

## Layout and responsive behavior
- Clear grouping, alignment, hierarchy and predictable spacing rhythm.
- Narrow viewport behavior, overflow, sticky elements and scroll affordances.
- Long labels, localization expansion, dense tables and empty collections.
- No content hidden behind clipped containers or inaccessible disclosures.

## Writing
- Labels describe actions and outcomes; errors explain recovery.
- Consistent terminology, concise instructions, meaningful empty states.
- No unsupported claims, ambiguous destructive actions or unexplained jargon.

## Typography and color
- Legible type scale, line length, wrapping and hierarchy.
- Semantic color roles with adequate contrast in all themes.
- Avoid color-only state and decorative gradients that weaken meaning.

## UI polish and motion
- Consistent control states, hit areas, icon meaning and visual affordances.
- Motion communicates causality and state; it must not delay frequent actions.
- Respect reduced motion and avoid unnecessary layout-triggering animation.

## Evidence rules
- Source can prove declared dimensions, semantic markup and token values.
- Rendered inspection is required for visual balance, clipping, actual contrast, responsive behavior and motion feel.
- A screenshot cannot prove implementation semantics; source alone cannot prove runtime appearance.
- State exact viewport, browser/device, command and result for checks performed.
