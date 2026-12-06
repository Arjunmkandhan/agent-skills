---
name: ui-impeccable
description: Design, redesign, critique, audit, polish, harden, and refine web or native interfaces with strong product context and deliberate visual craft.
---

# Impeccable UI Design

- **Activate when:** A user asks to design, redesign, shape, critique, audit, polish, simplify, harden, animate, or otherwise improve a frontend interface.
- **Boundary / Pair with:** This is the first stage of the UI pipeline. Follow with ui-better-interface for a holistic evidence-based review, then ui-emil-motion for final motion and interaction refinement.

Treat the design brief and product context as authoritative. Distinguish refinement (preserve incumbent identity outside scope) from redesign (replace the visual direction while preserving product truth and functionality).

## Workflow

1. Inspect repository instructions, PRODUCT.md, DESIGN.md, tokens, component library, current routes/screens, and available runtime or screenshot fixtures.
2. Resolve the surface mode: Persuade (conversion), Operate (task completion), Read (comprehension), or Experience (immersive content).
3. Clarify only missing product or visual decisions that cannot be inferred. Preserve explicit aesthetic constraints.
4. Establish hierarchy, layout, typography, color roles, spacing, component states, responsive behavior, and content before decorative effects.
5. Implement the requested design in the existing stack. Prefer the platform's native controls and existing tokens; avoid generic AI visual clichés and arbitrary gradients/cards.
6. Inspect the rendered result at the sizes it ships at. If runtime is unavailable, use current visual-regression fixtures and state the limitation.
7. Perform a first-pass critique and technical audit; fix evidenced issues before handing off.

Read [references/impeccable-workflow.md](references/impeccable-workflow.md) for modes, command mapping, and quality guardrails.

## Rules

- Finish the requested scope; do not leave half-implemented components or placeholder assets.
- Refinement preserves established identity, copy, and behavior unless authorized to change them.
- Do not invent product claims, content, or brand assets.
- Do not treat a missing DESIGN.md as proof that a project is greenfield.
- Do not install the upstream CLI or run project hooks without permission; use these instructions as a design playbook unless the user explicitly requests tool installation.
- Never claim visual verification without inspecting a rendered screen or a current fixture.

## Output contract

Return a Design Direction & Implementation Handoff: mode, product context inspected, design decisions, files changed, responsive/interaction states, rendered review evidence, and unresolved gaps.
