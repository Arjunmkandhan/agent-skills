---
name: workflow-context-budget
description: Minimize token usage and context rot by reading compressed project memory first, using targeted file slices, and keeping tool output concise.
---

# Memory-First Context Budget

- **Activate when:** Starting work in a repository with project memory or managing limited context during multi-step coding work.
- **Boundary / Pair with:** Use workflow-session-retrospective for end-of-session memory updates and workflow-memory-gardener for pruning stale project memory.


Treat context as a limited working set. Reuse durable project knowledge before rediscovering it, verify assumptions against source, and retain only high-signal state.

## Startup protocol

1. Confirm the target repository root and inspect Git status; preserve unrelated changes.
2. Before broad search or directory walks, read `.agent/memory/handoff.md`, `project-map.md`, and `gotchas.md` when present.
3. Load only relevant project playbooks from `.agent/skills/`.
4. Read the shared `SKILLS_INDEX.md` once, then open only the 1–3 relevant shared skills.
5. Never load raw transcripts, trace logs, generated build output, or full lockfiles into active context.

## Read and search discipline

- Prefer exact symbol search and narrow source slices; read at most 250 lines at a time unless the task requires more.
- Start with project-map paths, but verify paths and assumptions against the current working tree.
- Exclude vendor, build, cache, generated, minified, and binary directories from broad searches.
- Prefer source code, tests, schemas, and runtime evidence over duplicated documentation or speculation.
- Do not repeat discovery when valid memory already answers the question.

## Command and output discipline

- Use quiet test/build options when supported (`pytest -q`, `cargo check -q`, `./gradlew test --quiet`).
- Filter long output to relevant errors and summaries while preserving exit codes.
- Inspect scripts and mutation scope before executing them.
- Parallelize independent investigation; serialize shared-file edits and assign one owner for memory writes.

## Shared and project boundaries

- Treat shared `agent-skills/` as immutable during project execution; parallel agents may read it concurrently.
- Store mutable project state in `<project>/.agent/memory/` and local playbooks in `<project>/.agent/skills/`.
- Use temporary files followed by atomic replacement where supported.
- Keep secrets, personal data, raw logs, and unverified hypotheses out of memory.

Read [references/handoff-format.md](references/handoff-format.md) for project-memory schemas and line caps.

## Before finishing

Run `workflow-session-retrospective` for meaningful multi-step work. Confirm checks actually ran and report unresolved risks accurately.

## Output contract

Return a Context Handoff listing verified project-memory files read, relevant paths and constraints, the 1–3 skills selected, current task state, and the next concrete action.
