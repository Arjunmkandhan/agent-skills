---
name: ui-design-pipeline
description: Orchestrate a complete UI improvement in the required sequence: Impeccable, Better Interface, then Emil motion design and engineering.
---

# UI Design Pipeline

- **Activate when:** The user requests a substantial UI redesign, feature-interface implementation, visual overhaul, or end-to-end UI quality improvement.
- **Boundary / Pair with:** This is an orchestrator. It sequences ui-impeccable, ui-better-interface, and ui-emil-motion; it does not replace their detailed guidance.

## Mandatory order

1. **Impeccable — design and build:** Establish product context, visual direction, hierarchy, layout, tokens, responsive behavior and the initial implementation. Verify the rendered interface.
2. **Better Interface — inspect and correct:** Review accessibility, layout, writing, typography, color, UI polish and motion. Consolidate evidence-backed findings and fix confirmed issues within the authorized scope. Re-run checks.
3. **Emil Kowalski — motion finish:** Review whether motion is needed, refine easing/timing/interruptibility, reduce jank, respect reduced motion and verify representative interactions.

Do not reorder, skip, or run these stages in parallel. The later stages depend on the design and implementation produced by earlier stages.

## Execution rules

- Load the target project's AGENTS.md, product/design docs, stack, component library, and existing tokens first.
- Preserve explicit user requirements and established design constraints.
- If stage 1 reveals a blocking product ambiguity, use workflow-requirements-grill before implementation.
- Keep changes in the existing stack. Do not install upstream packages, CLIs, hooks, or browser tooling without authorization.
- Run available project checks after each meaningful implementation stage.
- Distinguish code inspection from rendered visual verification. State what was not run or inspected.
- Avoid broad scope expansion: improve the requested flow and its important states, not unrelated screens.

Read [references/pipeline-handoff.md](references/pipeline-handoff.md) for stage gates and handoff requirements.

## Output contract

Return a UI Pipeline Report with the three stages in order, design decisions, files changed, findings resolved/deferred, responsive/accessibility/motion verification, and explicit limitations.
