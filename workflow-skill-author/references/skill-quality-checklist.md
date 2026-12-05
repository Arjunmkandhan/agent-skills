# Shared Skill Quality Checklist

## Metadata and structure

- [ ] Folder name is lowercase kebab-case and matches YAML name exactly.
- [ ] YAML frontmatter opens and closes with standalone --- delimiters.
- [ ] Description is specific, actionable, and at least 20 characters.
- [ ] Active skill has one top-level SKILL.md; archived skills use SKILL.archived.md under _archive/.

## Instruction quality

- [ ] Trigger explains when the skill applies.
- [ ] Workflow is ordered and specific enough to execute.
- [ ] Constraints, safety boundaries, and failure conditions are explicit.
- [ ] Verification commands are real and use concise output where possible.
- [ ] No unnecessary overlap with another skill or repeated reference content.
- [ ] Detailed checklists and examples live in references/ when they would bloat the entrypoint.

## Links and routing

- [ ] Every relative Markdown link resolves from the skill folder.
- [ ] References are linked from SKILL.md at the point where they are needed.
- [ ] Skill can be discovered from SKILLS_INDEX.md without reading unrelated skills.
- [ ] Domain and description are concise enough to scan in the routing table.

## Final checks

- [ ] Run python _scripts/validate_and_index.py --strict.
- [ ] Run python _scripts/validate_and_index.py --strict --check-index.
- [ ] Review the final diff and verify no generated files or local memory were added accidentally.
