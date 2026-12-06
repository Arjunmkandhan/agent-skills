---
name: docs-technical-writing
description: Write and maintain concise, code-accurate READMEs, Architecture Decision Records (ADRs), API guides, and operational runbooks.
---

# Technical Writing and Documentation

Write for fast scanning and execution. Every path, flag, command, and environment variable must match the repository.

- **Activate when:** creating or updating READMEs, ADRs, API/CLI guides, migration notes, troubleshooting guides, or operational runbooks.
- **Boundary / Pair with:** Use workflow-spec-planner for pre-implementation plans and workflow-session-retrospective for project-memory handoffs. Update docs with the behavior change.

## Documentation rules

1. Inspect source entry points, scripts, flags, environment variable names, and configuration before writing.
2. Lead with prerequisites and exact working commands; distinguish verified behavior from assumptions.
3. Use short ADRs to record context, decision, alternatives, and consequences for non-obvious trade-offs.
4. Update affected docs in the same change as routes, flags, schemas, workflows, or defaults.
5. Prefer active voice, short paragraphs, useful tables, and concrete examples; remove filler and duplication.
6. Never invent commands, APIs, environment variables, or guarantees.

Read [references/adr-and-runbook-templates.md](references/adr-and-runbook-templates.md) for reusable formats.

## Output contract

Return Verified Documentation: updated file paths, key verified commands/configuration, ADR/runbook artifacts created, and any facts still awaiting runtime verification.