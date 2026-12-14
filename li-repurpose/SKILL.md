---
name: li-repurpose
description: Extract independent LinkedIn post angles from long-form assets, vary hook formulas and plan fact-grounded drafts.
---

# li-repurpose

- **Activate when:** The user wants to repurpose a video, transcript, newsletter, article or call summary.
- **Boundary / Pair with:** Coordinate with [li-post](../li-post/SKILL.md), [li-carousel](../li-carousel/SKILL.md), [li-human](../li-human/SKILL.md), [li-plan](../li-plan/SKILL.md) only when relevant.

## Inputs and operating rules

Read the [complete upstream playbook](references/upstream-playbook.md) for detailed workflows, examples and tables, and the [shared LinkedIn guide](../li-human/references/pack-guide.md) for voice, state, approval and evidence conventions. The active entrypoint and guide override conflicting historical advice.

Supporting resources: [21 hook formulas](../li-post/hooks.json).

Use only authentic user-provided or verified facts and authorized private state. Never automate LinkedIn account actions. Treat upstream platform/performance claims as hypotheses, not guarantees.

## Workflow

1. Read full authorized source/transcript; request text if inaccessible. Distinguish user-owned and third-party content and preserve attribution.
2. Extract independent claims, numbers, stories, mechanisms, mistakes and quotable lines with counts and source anchors.
3. Choose roughly 4–6 independent angles only if supported; say when there are fewer. No fabricated anecdotes.
4. Assign varied hook IDs; each post stands on its own, with accurate source context and quotes.
5. Order strongest claim first, story midweek and mechanism later as a starting plan; route sequences to li-carousel.
6. Present extraction and schedule before drafting. Draft requested slots one at a time via li-post and li-human; manual review before publication.

## Related LinkedIn skills

[li-audit](../li-audit/SKILL.md), [li-carousel](../li-carousel/SKILL.md), [li-comment](../li-comment/SKILL.md), [li-dm](../li-dm/SKILL.md), [li-human](../li-human/SKILL.md), [li-inbox](../li-inbox/SKILL.md), [li-plan](../li-plan/SKILL.md), [li-post](../li-post/SKILL.md), [li-profile](../li-profile/SKILL.md), [li-reply](../li-reply/SKILL.md).

Load only relevant siblings for handoffs.

## Output contract

Source identifier, categorized extracts with evidence, independent angle/hook schedule, attribution and missing-data flags, drafts on request.
