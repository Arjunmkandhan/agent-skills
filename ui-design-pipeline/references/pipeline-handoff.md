# UI pipeline stage gates

## Stage 1 — Impeccable

**Inputs:** user brief, product context, existing interface and project conventions.

**Must hand off:** selected surface mode, visual direction, hierarchy, tokens, responsive strategy, important interaction states, implementation paths, rendered screenshot/fixture evidence.

**Gate:** no moving to holistic review until the requested UI scope is implemented or a concrete blocker is recorded.

## Stage 2 — Better Interface

**Inputs:** stage 1 implementation and visual evidence.

**Must hand off:** resolved scope, domain coverage, consolidated ranked findings, evidence locations, fixes, tests and unreviewed domains.

**Gate:** no motion polish until high-impact accessibility, task-completion, layout and content issues are fixed or explicitly deferred with reason.

## Stage 3 — Emil motion

**Inputs:** reviewed interface, interaction inventory, target devices and reduced-motion requirements.

**Must hand off:** motion inventory, driver/property/timing choices, performance diagnosis, reduced-motion and pointer behavior, interaction evidence.

**Gate:** no final approval while a confirmed feel-breaking regression, inaccessible motion dependency, or obvious performance defect remains.

## Final handoff

Report:
- What changed and where.
- Which viewports/devices were inspected.
- Keyboard, focus, contrast, zoom and reduced-motion checks.
- Which interactions were tested and how.
- Build/lint/test results.
- Known gaps and what would be needed to verify them.

Never imply an animation was tested on a physical device if only source code or a desktop browser was inspected.
