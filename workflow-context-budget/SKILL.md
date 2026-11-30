---
name: workflow-context-budget
description: Manage coding-agent context efficiently by selecting relevant evidence, summarizing durable facts, and avoiding redundant file loading.
---

# Context Budget

Treat context as a working set. Gather enough evidence to make the next decision, then retain a compact record of what future work needs.

## Practice

- Start with repository structure, task-relevant entry points, and targeted search. Read narrow ranges before loading whole generated, lock, or vendor files.
- Prefer source-of-truth files, test failures, schemas, and runtime evidence over duplicated documentation or speculation.
- Summarize decisions, constraints, affected files, verification results, and open questions after a meaningful work phase. Link exact paths/identifiers rather than copying large content.
- Use scripts or tooling for bulk inspection, generation, and validation when they produce a concise result; inspect their scope before executing mutations.
- Avoid delegating or parallelizing work that shares a tight edit surface unless coordination will reduce, rather than create, merge risk.

Read [references/handoff-format.md](references/handoff-format.md) when a task must continue in a new session or agent.

## Verification

- Before implementation, verify that the selected files and assumptions cover the requested behavior; revisit discovery when evidence contradicts the summary.
