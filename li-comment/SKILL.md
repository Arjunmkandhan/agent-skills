---
name: li-comment
description: Draft specific LinkedIn comments using nine comment types, distinct options, and truthful evidence.
---

# li-comment

- **Activate when:** The user wants to comment on someone else's post or draft an engagement batch.
- **Boundary / Pair with:** Coordinate with [li-reply](../li-reply/SKILL.md), [li-human](../li-human/SKILL.md), [li-plan](../li-plan/SKILL.md) only when relevant.

## Inputs and operating rules

Read the [complete upstream playbook](references/upstream-playbook.md) for detailed workflows, examples and tables, and the [shared LinkedIn guide](../li-human/references/pack-guide.md) for voice, state, approval and evidence conventions. The active entrypoint and guide override conflicting historical advice.

Use only authentic user-provided or verified facts and authorized private state. Never automate LinkedIn account actions. Treat upstream platform/performance claims as hypotheses, not guarantees.

## Workflow

1. Read supplied post and author context; if inaccessible request text. Never scrape feeds or guess content.
2. Choose among nine types: datum, missing case, respectful disagreement, extend a line, real question, receipt, correction, reframe, one-liner. Consult the full table in the playbook.
3. Give two options of different types, usually 2–4 sentences, one idea each. Avoid generic praise, restatement, emoji openers and invented experiences.
4. Edit with li-human; retain names, meaning, quotations and technical terminology.
5. For batches of 5–10 supplied posts, give one genuinely tailored comment each. Record only confirmed activity if authorized.
6. Recommend one with a reason; user posts manually.

## Related LinkedIn skills

[li-audit](../li-audit/SKILL.md), [li-carousel](../li-carousel/SKILL.md), [li-dm](../li-dm/SKILL.md), [li-human](../li-human/SKILL.md), [li-inbox](../li-inbox/SKILL.md), [li-plan](../li-plan/SKILL.md), [li-post](../li-post/SKILL.md), [li-profile](../li-profile/SKILL.md), [li-reply](../li-reply/SKILL.md), [li-repurpose](../li-repurpose/SKILL.md).

Load only relevant siblings for handoffs.

## Output contract

Two labeled comment options and recommendation, or one draft per supplied post; missing facts flagged and manual review status.
