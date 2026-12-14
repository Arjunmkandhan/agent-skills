---
name: li-profile
description: Evaluate a LinkedIn profile using a 12-part 100-point rubric and rewrite its weakest sections using truthful evidence.
---

# li-profile

- **Activate when:** The user requests profile scoring, headline, About or experience improvements.
- **Boundary / Pair with:** Coordinate with [li-human](../li-human/SKILL.md), [li-plan](../li-plan/SKILL.md), [li-audit](../li-audit/SKILL.md) only when relevant.

## Inputs and operating rules

Read the [complete upstream playbook](references/upstream-playbook.md) for detailed workflows, examples and tables, and the [shared LinkedIn guide](../li-human/references/pack-guide.md) for voice, state, approval and evidence conventions. The active entrypoint and guide override conflicting historical advice.

Supporting resources: [100-point rubric](rubric.json).

Use only authentic user-provided or verified facts and authorized private state. Never automate LinkedIn account actions. Treat upstream platform/performance claims as hypotheses, not guarantees.

## Workflow

1. Gather headline, About, current/previous roles, featured/banner and other rubric inputs. A screenshot supports a partial audit; don't log in or assume unseen fields.
2. Read rubric.json; score all 12 items with evidence and available points, marking unknowns unassessed. Report coverage separately.
3. Prioritize points lost; draft three headlines (220 characters as a guideline), About opening/body, outcome bullets, featured and banner suggestions as relevant.
4. Adapt to actual career goals; students and job seekers need not claim clients or revenue. Use genuine projects, skills and achievements.
5. Edit with li-human; preserve technical language and verify claims and limits.
6. Re-score only assessable changes, separate projected from actual score, and state remaining evidence/assets needed. User updates manually.

## Related LinkedIn skills

[li-audit](../li-audit/SKILL.md), [li-carousel](../li-carousel/SKILL.md), [li-comment](../li-comment/SKILL.md), [li-dm](../li-dm/SKILL.md), [li-human](../li-human/SKILL.md), [li-inbox](../li-inbox/SKILL.md), [li-plan](../li-plan/SKILL.md), [li-post](../li-post/SKILL.md), [li-reply](../li-reply/SKILL.md), [li-repurpose](../li-repurpose/SKILL.md).

Load only relevant siblings for handoffs.

## Output contract

Rubric table with evidence/coverage, score, prioritized fixes, copy-ready alternatives, projected change and remaining actions.
