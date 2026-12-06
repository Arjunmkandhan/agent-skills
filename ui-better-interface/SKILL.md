---
name: ui-better-interface
description: Conduct an evidence-based holistic interface review across accessibility, layout, writing, typography, color, visual polish, and motion.
---

# Better Interface Review

- **Activate when:** Reviewing a screen, flow, feature, or product interface for usability, consistency, accessibility, and visual quality.
- **Boundary / Pair with:** Run after ui-impeccable as the second UI stage. Use ui-accessibility-audit for deeper standalone accessibility work and ui-emil-motion for final motion-specific review.

This skill owns review orchestration, scope, evidence, severity, and the consolidated verdict. It must not replace domain expertise with generic taste.

## Review workflow

1. Resolve and state the scope. Include loading, empty, error, success, disabled and narrow-width states where relevant. If the scope is too large, narrow to one complete user flow and disclose exclusions.
2. Recon the framework, styling system, component library, design tokens, supported viewports, preview/test commands, and project-specific UI guidance.
3. Review in this order: accessibility, layout, writing, typography, color, UI polish, motion. Use [references/interface-review-checklist.md](references/interface-review-checklist.md) as the domain checklist.
4. Inspect source and rendered behavior. Every finding needs a concrete file/line or component and evidence appropriate to the claim.
5. Rank by user impact and systemic reach. Merge symptoms caused by one shared token or component into one finding.
6. Prefer the cheapest sound fix: delete unnecessary UI, use native platform behavior, reuse existing tokens/components, correct a value, then add new abstractions only if required.
7. Run relevant checks. Mark unavailable or unexecuted checks as Not verified; do not imply they passed.

## Severity

- **HIGH:** blocks tasks, hides controls/content, misleads users, risks data loss, or causes repeated systemic failure.
- **MEDIUM:** meaningfully harms comprehension, efficiency, adaptability or consistency.
- **LOW:** isolated polish with limited task impact.

Escalate confirmed keyboard traps, missing accessible names/focus, inaccessible pointer-only flows, severe clipping at narrow widths/zoom, failed text contrast, color-only state, unsafe destructive actions, and errors without recovery guidance.

## Review posture

A deliberate design choice is not a defect merely because the reviewer prefers another style. A convention never excuses a functional, accessibility, or domain-rule failure. Review requests are read-only unless implementation is explicitly requested.

## Output contract

Return one consolidated Interface Review: scope and exclusions, coverage by domain, ranked findings with evidence and Before/After, verification performed, unreviewed domains, and explicit Approve/Block verdict.
