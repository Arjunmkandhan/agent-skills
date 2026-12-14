---
name: li-inbox
description: Triage user-provided LinkedIn messages into leads, recruiters, peers, requests and spam; draft prioritized replies.
---

# li-inbox

- **Activate when:** The user supplies LinkedIn inbox messages or asks whether to reply.
- **Boundary / Pair with:** Coordinate with [li-dm](../li-dm/SKILL.md), [li-reply](../li-reply/SKILL.md), [li-human](../li-human/SKILL.md) only when relevant.

## Inputs and operating rules

Read the [complete upstream playbook](references/upstream-playbook.md) for detailed workflows, examples and tables, and the [shared LinkedIn guide](../li-human/references/pack-guide.md) for voice, state, approval and evidence conventions. The active entrypoint and guide override conflicting historical advice.

Use only authentic user-provided or verified facts and authorized private state. Never automate LinkedIn account actions. Treat upstream platform/performance claims as hypotheses, not guarantees.

## Workflow

1. Read supplied messages or screenshots, not the account or scraped inbox; minimize personal data in summaries.
2. Classify LEAD, RECRUITER, PEER, ASK or SPAM; show counts first and retain enough context to match drafts.
3. Look for sequence indicators: generic invite, immediate generic message, calendar link and timed bump. Mark uncertainty, not proof of automation.
4. Prioritize relevant leads and recruiters; answer real questions, ask for missing level, compensation and work arrangement, and offer honest next steps.
5. For specific asks offer useful advice; decline broad ones warmly. Suggest ignoring spam; never archive, block or send automatically.
6. Edit response drafts with li-human; verify no invented offers or sensitive disclosures.

## Related LinkedIn skills

[li-audit](../li-audit/SKILL.md), [li-carousel](../li-carousel/SKILL.md), [li-comment](../li-comment/SKILL.md), [li-dm](../li-dm/SKILL.md), [li-human](../li-human/SKILL.md), [li-plan](../li-plan/SKILL.md), [li-post](../li-post/SKILL.md), [li-profile](../li-profile/SKILL.md), [li-reply](../li-reply/SKILL.md), [li-repurpose](../li-repurpose/SKILL.md).

Load only relevant siblings for handoffs.

## Output contract

Bucket counts, item classifications and reasons, priority actions, selected copy-ready drafts and manual action recommendations.
