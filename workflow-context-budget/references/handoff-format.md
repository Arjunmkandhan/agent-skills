# Project Memory Schemas and Line Caps

All mutable project state belongs in <project>/.agent/memory/. Keep startup memory below 220 lines total; write high-signal facts, not diaries.

## .agent/memory/project-map.md — maximum 100 lines

Record entry points and cross-module boundaries:

```markdown
# Project Map
- Stack & Build: <language, framework, build command>
- Quiet Test Command: <fast reliable verification command>
- Entry Points: <main app/server/CLI files>

## Feature & Module Boundaries
- <feature>: <path> -> depends on <module/schema/event>

## Crystallized Workflows
- <workflow>: .agent/skills/<workflow>/SKILL.md
```

## .agent/memory/gotchas.md — maximum 80 lines

Store verified invariants, one per line.

## .agent/memory/handoff.md — maximum 40 lines

Overwrite this file at session end with Goal, Completed, Decisions & Constraints, Blockers / Open Risks, and exact Next Step.

Never store credentials, private keys, raw stack traces, or copied transcripts. Verify paths before retaining them and prune stale entries after refactors.
