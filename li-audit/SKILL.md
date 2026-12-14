---
name: li-audit
description: Audit LinkedIn posts and analytics using engagement rate, reach multiple, comment ratio, and evidence-backed recommendations.
---

# li-audit

- **Activate when:** The user provides published posts, analytics, or screenshots and wants to know what worked.
- **Boundary / Pair with:** Coordinate with [li-plan](../li-plan/SKILL.md), [li-post](../li-post/SKILL.md) only when relevant.

## Inputs and operating rules

Read the [complete upstream playbook](references/upstream-playbook.md) for detailed workflows, examples and tables, and the [shared LinkedIn guide](../li-human/references/pack-guide.md) for voice, state, approval and evidence conventions. The active entrypoint and guide override conflicting historical advice.

Supporting resources: [Hook formulas](../li-post/hooks.json).

Use only authentic user-provided or verified facts and authorized private state. Never automate LinkedIn account actions. Treat upstream platform/performance claims as hypotheses, not guarantees.

## Workflow

1. Request analytics export, screenshots or post counts; read authorized local log. Identify date range and follower count.
2. Compute engagement rate = (reactions + comments + reposts) / impressions; comment ratio = comments / reactions; reach multiple = impressions / followers; saves/sends per impression when available. Mark missing or zero denominators N/A.
3. Rank by engagement and reach multiple, not raw impressions. Compare top/bottom five by hook ID, format, length, theme, first-hour replies and timing last.
4. Show sample size, evidence, uncertainty and correlation versus causation. Treat small samples as exploratory.
5. Recommend stop/do-more decisions and experiments; pass findings to li-plan.

## Related LinkedIn skills

[li-carousel](../li-carousel/SKILL.md), [li-comment](../li-comment/SKILL.md), [li-dm](../li-dm/SKILL.md), [li-human](../li-human/SKILL.md), [li-inbox](../li-inbox/SKILL.md), [li-plan](../li-plan/SKILL.md), [li-post](../li-post/SKILL.md), [li-profile](../li-profile/SKILL.md), [li-reply](../li-reply/SKILL.md), [li-repurpose](../li-repurpose/SKILL.md).

Load only relevant siblings for handoffs.

## Output contract

Date range, sample size, calculations, top/bottom rankings, confidence and evidence, stop/do-more actions and next-week tests.
