---
name: ui-frontend-design
description: Design or implement polished web interfaces with a coherent visual system, responsive behavior, and intentional interaction states.
---

# Frontend Design

- **Activate when:** Designing or implementing web interfaces, responsive layouts, reusable components, or visual interaction states.
- **Boundary / Pair with:** Use ui-accessibility-audit for a dedicated accessibility review and web-react-nextjs for framework-specific rendering boundaries.


Translate product goals and real content into an interface with hierarchy, rhythm, and clear actions. Do not add visual novelty that obscures use.

## Design decisions

- Inspect the existing product, tokens, components, and screenshots before inventing a new visual language. Preserve established patterns unless the task asks for redesign.
- Establish a small token set for type scale, spacing, color roles, radii, elevation, and motion; use semantic names rather than one-off values.
- Design content hierarchy before decorative styling. Optimize primary task completion, scanability, and action clarity.
- Build responsive layouts from constraints and content behavior, not a single desktop mockup. Define narrow, medium, and wide behavior for navigation, dense data, and long labels.
- Include loading, empty, error, disabled, focus, validation, success, and destructive states where the component can encounter them.

## Implementation quality

- Compose reusable primitives and components around actual variation. Avoid both copy-pasted markup and prematurely generic "universal" components.
- Use real or representative content and inspect the rendered result at target sizes. Visual review is required for visual work.

Read [references/design-review.md](references/design-review.md) for a concise visual and responsive review pass.

## Distinctive visual direction

- For a new design or an intentional redesign, make aesthetic decisions from the product's subject, audience and real content rather than repeating familiar dashboard or landing-page patterns.
- Compare a compact palette/type/layout plan to the brief before coding. Make typography, visual hierarchy and motion convey meaning; avoid decorative labels, identical card grids and gratuitous effects unless the brief justifies them.
- Preserve existing design systems and user requirements; distinctive design is not permission to add unrelated changes.

Load [Anthropic's frontend-design guidance](references/anthropic-frontend-design/UPSTREAM.md) for detailed visual direction and critique. See its [source and license notes](references/anthropic-frontend-design/SOURCE.md).

## Verification

- Check keyboard focus, contrast, zoom/reflow, and at least one small and one wide viewport before handing off.

## Output contract

Return a UI Design & Implementation Handoff containing information hierarchy, design tokens, responsive behavior, interaction states, accessibility checks, visual review, and verification results.
