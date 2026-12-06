---
name: workflow-memory-gardener
description: Prune stale project-memory entries, merge duplicates, and keep durable agent context compact as a codebase evolves.
---

# Memory Gardener

- **Activate when:** Pruning, deduplicating, or verifying project memory after codebase changes or when memory files exceed their limits.
- **Boundary / Pair with:** Use workflow-session-retrospective to capture a completed session and workflow-skill-crystallizer to extract repeatable local workflows.


Run after major refactors, module moves, architecture changes, or when a memory file exceeds its line cap.

## Gardening protocol

1. Read .agent/memory/project-map.md, gotchas.md, and handoff.md; inspect the current project tree and relevant source before changing claims.
2. Verify every path, symbol, command, and dependency in memory. Remove or rewrite entries demonstrably stale.
3. Merge duplicate or overlapping rules; preserve distinct rules with different failure modes.
4. Rewrite verbose notes as concise Subject -> Action -> Reason rules, retaining exact paths and useful commands.
5. If three or more gotchas describe one repeatable recipe, crystallize it into .agent/skills/<name>/SKILL.md and replace duplicated details with one pointer.
6. Enforce caps: project-map <= 100 lines, gotchas <= 80 lines, handoff <= 40 lines. Prefer fewer lines; never pad.
7. If a claim cannot be verified, mark it unverified in the handoff rather than silently accepting it.

Read [references/pruning-checklist.md](references/pruning-checklist.md) before pruning or merging memory.

## Safety and concurrency

- Never store secrets, credentials, personal data, transcripts, or raw logs.
- Assign one agent as memory writer; parallel agents submit candidate facts to that owner.
- Use temporary files and atomic replacement where supported.

## Verification

Confirm line caps, verify retained paths, remove contradictions, and summarize pruning in the current handoff.

## Output contract

Return a Memory Pruning Record listing verified paths/claims retained, stale or duplicate entries removed, line-cap results, and remaining unverified items.
