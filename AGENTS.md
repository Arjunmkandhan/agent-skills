# Repository Agent Instructions

This repository contains shared, reusable agent skills. Treat its active skill folders as maintained playbooks, not as a place for project runtime state.

## Before editing

1. Read SKILLS_INDEX.md and load only the 1–3 skills relevant to the requested change.
2. Check git status and the current branch; preserve unrelated changes.
3. Read the target skill and only the references needed for the task.
4. Keep active skills in top-level folders. Store archived skills under _archive/ using SKILL.archived.md.

## Skill authoring rules

- Follow workflow-skill-author when creating or substantially revising a skill.
- Every active SKILL.md must state Activate when and Boundary / Pair with near the top, end with a deterministic Output contract, and stay at or below 70 lines; place detailed material in references/.
- YAML name must exactly match its folder name; descriptions must be actionable and at least 20 characters.
- Keep SKILL.md focused. Put long checklists and examples in references/ and link them from the skill entrypoint.
- Do not place project-specific memory, logs, credentials, or generated runtime state in this shared repository.
- Regenerate SKILLS_INDEX.md; do not edit its catalog rows by hand.

## Validation

From the repository root, run:

```bash
python _scripts/validate_and_index.py --strict
python _scripts/validate_and_index.py --strict --check-index
```

On Windows, also-supported PowerShell validation is:

```powershell
.\_scripts\validate-skills.ps1 -Strict
```

The GitHub Actions workflow runs the cross-platform strict check on pushes and pull requests.

## Commit discipline

Use focused conventional commits (for example, feat(skills): add a database migration playbook). Review the diff, run validation, and report any checks that could not be executed. Do not claim a push, test, or validation succeeded unless its result was observed.
