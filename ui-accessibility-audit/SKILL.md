---
name: ui-accessibility-audit
description: Audit or implement web UI accessibility using semantic structure, keyboard behavior, accessible names, and user-tested interaction patterns.
---

# Accessibility Audit

- **Activate when:** Auditing or implementing web accessibility, semantics, keyboard interaction, accessible names, or assistive-technology support.
- **Boundary / Pair with:** Use ui-frontend-design for general visual implementation; keep this skill focused on semantic, keyboard, and assistive-technology behavior.


Start with native semantic HTML and verify with keyboard and assistive technology behavior. ARIA cannot repair an interaction model that is fundamentally wrong.

## Review and implementation

- Map headings, landmarks, controls, form labels/errors, dialogs, dynamic regions, media, and data tables to the intended user task.
- Ensure every interactive control is keyboard-operable with a visible focus indicator, logical order, no keyboard trap, and predictable escape/return behavior.
- Give controls and inputs programmatic names, convey validation and status changes without relying only on color or motion, and preserve meaningful content order at reflow/zoom.
- Use contrast, target size, motion preferences, and pointer alternatives appropriate to the supported standard and product audience.
- Prefer native elements. Apply ARIA roles/states only when native semantics cannot express the component, then implement the full keyboard and focus behavior the role implies.

## Reporting

- Report the affected user journey, impact, reproduction method, standard/success criterion when known, and a practical fix. Distinguish confirmed failures from heuristics.

Read [references/audit-method.md](references/audit-method.md) for an efficient manual audit sequence.

## Verification

- Test keyboard-only use and at least one screen reader path for changed complex components; run automated checks as a supplement, not a sign-off.

## Output contract

Return an Accessibility Findings & Verification Report containing affected journeys, severity, reproduction, relevant success criteria, remediation, keyboard/screen-reader results, and remaining gaps.
