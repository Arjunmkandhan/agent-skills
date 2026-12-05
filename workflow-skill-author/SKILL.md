---
name: workflow-skill-author
description: Create, update, and validate maintainable agent skills with consistent frontmatter, focused instructions, references, and generated routing metadata.
---

# Shared Skill Authoring

Use this workflow whenever adding or substantially revising a skill in the shared agent-skills repository.

## Authoring process

1. Confirm the task belongs in the shared repository. Project-specific playbooks belong in <project>/.agent/skills/ and must not mutate shared skills during project execution.
2. Create one top-level kebab-case folder with a single SKILL.md. Keep archived material under _archive/ and name it SKILL.archived.md so it is not routed as active.
3. Add YAML frontmatter with a name exactly matching the folder and a clear description of at least 20 characters.
4. Write task-oriented instructions: trigger, inputs/context, ordered workflow, constraints, verification, and stop/escalation conditions. Avoid generic filler and duplicated reference content.
5. Move detailed checklists, schemas, examples, and domain-specific background into references/. Link every local reference with a relative Markdown link from SKILL.md.
6. Keep the skill independently useful and narrowly scoped. Cross-link other skills only when the dependency is genuinely useful; do not create chains that force agents to load many files.
7. Add durable repository-wide conventions to root AGENTS.md only when they apply to contributors and all agents.
8. Regenerate the routing index after edits. Never hand-maintain SKILLS_INDEX.md.

## Validation

Run the cross-platform validator from the repository root:

```bash
python _scripts/validate_and_index.py --strict
```

This regenerates SKILLS_INDEX.md. To verify that the committed index is current without modifying files:

```bash
python _scripts/validate_and_index.py --strict --check-index
```

On Windows, the equivalent PowerShell check is:

```powershell
.\_scripts\validate-skills.ps1 -Strict
```

Read [references/skill-quality-checklist.md](references/skill-quality-checklist.md) before finalizing a new or substantially changed skill.

## Safety

- Never commit secrets, user-specific project memory, credentials, raw transcripts, or machine-local paths.
- Preserve existing user changes and keep commits focused.
- Verify local links, examples, and commands against the repository before claiming validation passed.
