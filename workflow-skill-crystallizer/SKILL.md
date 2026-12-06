---
name: workflow-skill-crystallizer
description: Convert repeated project implementation patterns into concise local SKILL.md playbooks so future agents can execute them without rediscovery.
---

# Skill Crystallizer

- **Activate when:** A project workflow has repeated or uses a stable multi-file sequence worth capturing as a local playbook.
- **Boundary / Pair with:** Use workflow-skill-author when a generic playbook is ready for promotion into the shared repository.


Create a project-specific playbook when a workflow repeats at least twice or requires a stable sequence across three or more files.

## Scope and destination

- Project-specific workflows belong in <project>/.agent/skills/<kebab-case-name>/SKILL.md.
- Do not edit the shared skills directory during project work. Shared playbooks are immutable and readable by parallel agents.
- For cross-project workflows, create and validate locally first; record a promotion candidate in the handoff for separate review in the shared repository.

## Crystallization steps

1. Identify trigger, ordered file touchpoints, registration hooks, naming rules, and verification command.
2. Verify paths and commands against the current project tree and source.
3. Write a compact playbook (target under 90 lines) with frontmatter, trigger, ordered steps, invariants, and verification.
4. Set YAML name to exactly match the skill folder. Keep descriptions actionable and at least 20 characters.
5. Add a one-line pointer under Crystallized Workflows in .agent/memory/project-map.md.
6. Test on a real change when feasible; otherwise mark it unexercised in the handoff.

Read [references/skill-blueprint.md](references/skill-blueprint.md) before writing a new project playbook.

## Minimal playbook structure

```markdown
---
name: <folder-name>
description: <when to use this workflow and its outcome>
---

# <Workflow>

## Trigger
- <specific repeat condition>

## Steps
1. <verified/path> — <change>

## Invariants
- <verified rule>

## Verification
- <quiet command>
```

## Promotion

Promote only generic workflows without project secrets or proprietary data. Validate and review before adding centrally. Never auto-copy local project memory into shared skills.

## Output contract

Return a Local Skill Blueprint containing trigger, ordered file touchpoints, invariants, verification command, trial status, and whether promotion to shared skills is justified.
