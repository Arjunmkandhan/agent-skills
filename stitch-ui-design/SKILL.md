---
name: stitch-ui-design
description: Create or refine implementation-ready web and mobile interface concepts in Google Stitch while preserving product requirements and a coherent design system.
---

# Stitch UI Design

- **Activate when:** Creating or refining web or mobile interface concepts in Google Stitch for implementation handoff.
- **Boundary / Pair with:** Use ui-frontend-design or mobile-android-ui-ux for implementation; a Stitch artifact is a design handoff, not a working product.


Use Stitch to explore and communicate a deliberate design direction, then review the generated result as a design artifact—not as evidence that the product is implemented.

## Before generating

- Identify the target user, task, content, primary action, required screens, platform, and supplied brand/system constraints. Make only low-risk assumptions; ask when a missing choice changes the product.
- Inspect existing design tokens, components, screenshots, and copy before proposing a new style. Choose a clear visual direction appropriate to the product rather than a generic trend.
- Describe hierarchy, information architecture, responsive behavior, and interaction states in the prompt. Use realistic content and explicit components rather than asking for a "beautiful" screen.

## Generate and refine

- Keep related screens consistent through shared typography, spacing, colors, navigation, and component patterns.
- Review hierarchy, scanability, contrast, focus/interaction affordances, overflow, touch targets, loading/empty/error states, and narrow/wide layouts.
- Iterate on concrete observed issues. Do not add gradients, glass effects, animation, or dense dashboard widgets unless they serve the requested product and content.
- Hand off reusable tokens, component boundaries, responsive rules, assets, and state requirements so implementation does not need to reverse-engineer the design.

Read [references/stitch-prompt-and-review.md](references/stitch-prompt-and-review.md) when writing a generation prompt or evaluating a multi-screen result.

## Verification

- Compare the final design against the requested user task and inspect it at the target form factors; identify any visual-only assumptions that need implementation work.

## Output contract

Return a Stitch Design Handoff containing the design direction, screens and states, reusable tokens/components, responsive rules, assets, unresolved assumptions, and implementation caveats.
