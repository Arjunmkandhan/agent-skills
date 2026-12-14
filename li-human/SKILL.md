---
name: li-human
description: Edit LinkedIn drafts for natural personal voice using local typography, vocabulary and structural checks; report heuristic scores honestly.
---

# li-human

- **Activate when:** A writing skill hands off a draft or a user asks for plain-language editing and voice consistency.
- **Boundary / Pair with:** Coordinate with [li-post](../li-post/SKILL.md), [li-comment](../li-comment/SKILL.md), [li-reply](../li-reply/SKILL.md), [li-dm](../li-dm/SKILL.md), [li-profile](../li-profile/SKILL.md), [li-carousel](../li-carousel/SKILL.md), [li-inbox](../li-inbox/SKILL.md) only when relevant.

## Inputs and operating rules

Read the [complete upstream playbook](references/upstream-playbook.md) for detailed workflows, examples and tables, and the [shared LinkedIn guide](references/pack-guide.md) for voice, state, approval and evidence conventions. The active entrypoint and guide override conflicting historical advice.

Supporting resources: [Cleaner](humanize.py); [Scorer](detect.py); [Lexicon](slop.json); [Voice template](references/voice-template.md).

Use only authentic user-provided or verified facts and authorized private state. Never automate LinkedIn account actions. Treat upstream platform/performance claims as hypotheses, not guarantees.

## Workflow

1. Read authorized voice samples; use the local tools only on private draft copies. Do not edit the shared lexicon during project work.
2. Protect factual claims, citations, technical terms, names, quotations, emoji and meaningful Unicode. The scripts are English-centric and may damage other languages or emoji; skip unsafe normalizations.
3. Run the cleaner and inspect invisible/spacing, typography, vocabulary and structural reports. Rewrite flagged structures with judgment and retain authentic wording.
4. Run the scorer for burstiness, specificity, lexicon density, typography and voice. Overall = 60% mean + 40% minimum; PASS requires overall ≥70 and each check ≥55.
5. Treat scores as local style heuristics, not proof of authorship or external detection. Short texts may be unscorable; do not force PASS or promise detector evasion. Preserve meaningful attribution and provenance.
6. If tools cannot run, edit manually and label scores not run; never fabricate results.

## Local commands

Run in the installed li-human folder with private input/output paths:
```bash
python3 humanize.py /path/to/draft.txt -o /path/to/clean.txt --report
python3 detect.py /path/to/draft.txt /path/to/clean.txt --json
```
Text-mode non-PASS exit status is a style verdict, not a runtime failure. JSON mode reports scores. Both scripts accept `--lexicon` for a private custom copy.

## Related LinkedIn skills

[li-audit](../li-audit/SKILL.md), [li-carousel](../li-carousel/SKILL.md), [li-comment](../li-comment/SKILL.md), [li-dm](../li-dm/SKILL.md), [li-inbox](../li-inbox/SKILL.md), [li-plan](../li-plan/SKILL.md), [li-post](../li-post/SKILL.md), [li-profile](../li-profile/SKILL.md), [li-reply](../li-reply/SKILL.md), [li-repurpose](../li-repurpose/SKILL.md).

Load only relevant siblings for handoffs.

## Output contract

Edited copy, meaningful changes, remaining caveats and observed scores/verdict if run; otherwise explicit not-run status.
