---
name: li-reply
description: Prioritize and draft replies to comments on the user's LinkedIn posts by substance, leads, peers, support and noise.
---

# li-reply

- **Activate when:** The user supplies comments under their own post or asks how to respond to a critic or lead.
- **Boundary / Pair with:** Coordinate with [li-comment](../li-comment/SKILL.md), [li-dm](../li-dm/SKILL.md), [li-human](../li-human/SKILL.md) only when relevant.

## Inputs and operating rules

Read the [complete upstream playbook](references/upstream-playbook.md) for detailed workflows, examples and tables, and the [shared LinkedIn guide](../li-human/references/pack-guide.md) for voice, state, approval and evidence conventions. The active entrypoint and guide override conflicting historical advice.

Use only authentic user-provided or verified facts and authorized private state. Never automate LinkedIn account actions. Treat upstream platform/performance claims as hypotheses, not guarantees.

## Workflow

1. Read supplied comments and original post; never scrape the thread.
2. Classify each LEAD, SUBSTANCE, PEER, SUPPORT or NOISE; show counts and prioritize genuine questions.
3. Answer real questions publicly, match length, use names naturally and do not withhold useful answers to drive DMs.
4. For critics acknowledge the true part then respond respectfully once. For leads answer fully without pressure; support can get a brief reply or like; ignore spam as appropriate.
5. Edit with li-human; verify facts, attribution and tone.
6. Group copy-ready replies with skipped reasons; user reviews and posts manually.

## Related LinkedIn skills

[li-audit](../li-audit/SKILL.md), [li-carousel](../li-carousel/SKILL.md), [li-comment](../li-comment/SKILL.md), [li-dm](../li-dm/SKILL.md), [li-human](../li-human/SKILL.md), [li-inbox](../li-inbox/SKILL.md), [li-plan](../li-plan/SKILL.md), [li-post](../li-post/SKILL.md), [li-profile](../li-profile/SKILL.md), [li-repurpose](../li-repurpose/SKILL.md).

Load only relevant siblings for handoffs.

## Output contract

Counts by bucket, prioritized replies tied to comments, skipped reasons, uncertain claims and review status.
