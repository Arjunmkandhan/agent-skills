# Project Agent Protocol

## Shared Skills Router (Read-Only)
- Configure the absolute path to the shared skills directory (for example, ~/agent-skills); do not assume one path works on every OS.
- Read shared SKILLS_INDEX.md once, then load only the 1–3 skills relevant to the task.
- Apply workflow-context-budget at task start and workflow-session-retrospective before finishing meaningful multi-step work.
- Shared skills are immutable during project execution; never write project state or logs there.

## Project Memory (Read First, Write on Exit)
1. Before broad search or directory walks, read .agent/memory/handoff.md, project-map.md, and gotchas.md.
2. Load relevant local playbooks from .agent/skills/ before rediscovering repeated workflows.
3. Verify memory against current code; stale notes never override source.
4. Keep reads targeted (normally <= 250 lines per slice) and commands quiet while preserving exit codes.
5. Update memory via workflow-session-retrospective; prune stale or over-cap memory via workflow-memory-gardener.

## Parallel Agent Coordination
- Parallelize independent investigation/review and assign explicit file ownership for edits.
- Only one agent writes project memory at a time; others send candidate facts to that owner.
- Shared skills are read-only, so concurrent readers need no lock.
