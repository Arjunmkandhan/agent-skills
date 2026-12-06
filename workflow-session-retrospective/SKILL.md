---
name: workflow-session-retrospective
description: Compress completed multi-step work into verified project memory updates and a concise handoff for the next coding-agent session.
---

# Session Retrospective

- **Activate when:** Finishing a meaningful multi-step coding session and preparing verified memory updates or a handoff.
- **Boundary / Pair with:** Use workflow-memory-gardener for deeper pruning and workflow-skill-crystallizer when a repeatable implementation sequence has emerged.


Run before finishing a multi-step feature, bug fix, investigation, or session with non-obvious failures. Convert discoveries into a compact, trustworthy starting point for the next agent.

## Distillation

1. Review changed files, commands, test outcomes, and decisions. Separate verified facts from guesses.
2. Add at most two new atomic rules to .agent/memory/gotchas.md. Merge duplicates; cite exact path or symbol.
3. Update .agent/memory/project-map.md only when an entry point, module boundary, dependency, build command, or workflow pointer changed.
4. Overwrite .agent/memory/handoff.md with Goal, Completed, Decisions & Constraints, Blockers / Open Risks, and exact Next Step. Keep it under 40 lines.
5. Enforce caps: project-map 100 lines, gotchas 80 lines, handoff 40 lines. Run workflow-memory-gardener when a cap is exceeded or memory is stale/duplicated.
6. If a workflow repeated 2+ times or has a stable 3+ file sequence, flag it for workflow-skill-crystallizer.

## Quality gates

- Record durable facts supported by source or command output.
- Do not store chronology, raw output, generic advice, secrets, personal data, or speculation.
- Preserve valid existing knowledge; do not delete rules merely because they were unused.
- If no useful memory change exists, leave memory unchanged except for a necessary handoff update.
- Use temporary-file plus atomic-replace writes where supported; assign one agent as memory owner.

Read [references/distillation-rules.md](references/distillation-rules.md) before compacting project memory.

## Completion

Confirm all memory files are within caps, referenced paths exist, and the handoff names the exact next action.

## Output contract

Return a Session Handoff with Goal, Completed, Decisions & Constraints, Blockers / Open Risks, and an exact Next Step, plus any verified memory updates made.
