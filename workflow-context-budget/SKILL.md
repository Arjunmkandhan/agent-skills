---
name: workflow-context-budget
description: Minimize token usage and context rot by reading compressed project memory first, using targeted file slices, and keeping tool output concise.
---

# Memory-First Context Budget

Treat context as a limited working set. Read durable project knowledge before rediscovering it, verify assumptions against source, and retain only high-signal state.

## Startup protocol — before broad search

1. Confirm the target repository root and inspect Git status; preserve unrelated user changes.
2. Check for .agent/memory/. Read handoff.md, project-map.md, and gotchas.md before broad grep, recursive listing, or directory walks.
3. If .agent/skills/ exists, load only local playbooks relevant to the task.
4. Read shared SKILLS_INDEX.md once, then open only the 1–3 relevant shared skills.
5. Never load raw transcripts, trace logs, generated build output, or full lockfiles into active context.

## Read and search discipline

- Prefer exact symbol search and narrow source slices. Do not read more than 250 lines from a file in one pass unless explicitly required.
- Start with project-map paths, but verify relevant paths and assumptions against the working tree.
- Exclude vendor, build, cache, generated, minified, and binary directories from broad searches.
- Prefer source code, tests, schemas, and runtime evidence over duplicated documentation or speculation.
- Do not repeat discovery when valid memory already answers the question.

## Command and output discipline

- Use quiet test/build options when supported (pytest -q, cargo check -q, ./gradlew test --quiet).
- Filter long output to relevant errors and summaries while preserving exit codes.
- Inspect scripts and their mutation scope before execution.
- Parallelize independent investigation; serialize edits to shared files and assign one owner for memory writes.

## Shared and project boundaries

- Treat shared agent-skills/ as immutable during project execution. Agents may read concurrently without lock conflicts.
- Store mutable project state only under <project>/.agent/memory/ and project-specific playbooks under <project>/.agent/skills/.
- Use temporary files followed by atomic replacement where supported. Never write project logs or runtime state into the shared skills directory.
- Keep secrets, personal data, raw logs, and unverified hypotheses out of memory.

Read references/handoff-format.md for schemas and hard line caps.

## Before finishing

Run workflow-session-retrospective for each meaningful multi-step task. Confirm checks actually ran and report unresolved risks accurately.
