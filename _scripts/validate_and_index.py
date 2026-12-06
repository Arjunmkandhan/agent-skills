#!/usr/bin/env python3
"""Validate active skills and generate/check the compact routing index."""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path
from urllib.parse import unquote


FRONTMATTER_RE = re.compile(
    r"\A\ufeff?---\r?\n(?P<yaml>.*?)\r?\n---(?:\r?\n|\Z)",
    re.DOTALL,
)
NAME_RE = re.compile(r"(?m)^name:\s*(?P<value>[^\s#]+)\s*$")
DESCRIPTION_RE = re.compile(r"(?m)^description:\s*(?P<value>.+?)\s*$")
MARKDOWN_LINK_RE = re.compile(r"!?\[[^\]]+\]\((?P<target>[^)]+)\)")
PLACEHOLDER_RE = re.compile(r"(?m)^1\.\s*$|^-\s*$")
MAX_SKILL_LINES = 70

INDEX_HEADER = """# Shared Skills Router (Auto-Generated)

> Shared playbooks are read-only during project work. Load only the 1–3 relevant skills; store mutable state in the target project .agent/ directory.

## Always-on execution loop
- Start: Read workflow-context-budget/SKILL.md, then target project .agent/memory/ before broad search.
- Finish: Run workflow-session-retrospective/SKILL.md before ending meaningful multi-step work.
- Repeat: Use workflow-skill-crystallizer/SKILL.md when a workflow repeats or has a stable 3+ file sequence.
- Prune: Use workflow-memory-gardener/SKILL.md after refactors or when memory caps are exceeded.

## Skills by domain

| Domain | Skill | When to load | Entrypoint |
| --- | --- | --- | --- |
"""


def read_frontmatter(skill_file: Path) -> tuple[str, str] | None:
    content = skill_file.read_text(encoding="utf-8-sig")
    match = FRONTMATTER_RE.match(content)
    if not match:
        return None
    yaml_text = match.group("yaml")
    name_match = NAME_RE.search(yaml_text)
    description_match = DESCRIPTION_RE.search(yaml_text)
    if not name_match or not description_match:
        return None
    return name_match.group("value").strip(), description_match.group("value").strip()


def active_skill_directories(root: Path) -> list[Path]:
    return sorted(
        (
            path
            for path in root.iterdir()
            if path.is_dir()
            and not path.name.startswith("_")
            and (path / "SKILL.md").is_file()
        ),
        key=lambda path: path.name,
    )


def validate_skill(root: Path, skill_dir: Path, errors: list[str]) -> tuple[str, str, str] | None:
    skill_file = skill_dir / "SKILL.md"
    content = skill_file.read_text(encoding="utf-8-sig")
    metadata = read_frontmatter(skill_file)
    if metadata is None:
        errors.append(f"{skill_dir.name}: SKILL.md needs valid YAML frontmatter with name and description")
        return None

    name, description = metadata
    if name != skill_dir.name:
        errors.append(f"{skill_dir.name}: frontmatter name must match folder name")
    if len(description) < 20:
        errors.append(f"{skill_dir.name}: description is missing or too short")
    if PLACEHOLDER_RE.search(content):
        errors.append(f"{skill_dir.name}: contains an unfinished list placeholder")

    line_count = len(content.splitlines())
    if line_count > MAX_SKILL_LINES:
        errors.append(f"{skill_dir.name}: SKILL.md has {line_count} lines; maximum is {MAX_SKILL_LINES}")
    if not re.search(r"(?m)^- \\*\\*Activate when:\\*\\* .+$", content):
        errors.append(f"{skill_dir.name}: SKILL.md must include an Activate when trigger")
    if not re.search(r"(?m)^- \\*\\*Boundary / Pair with:\\*\\* .+$", content):
        errors.append(f"{skill_dir.name}: SKILL.md must include a Boundary / Pair with handoff")
    if not re.search(r"(?m)^## Output contract\\s*$", content):
        errors.append(f"{skill_dir.name}: SKILL.md must include an Output contract section")

    for match in MARKDOWN_LINK_RE.finditer(content):
        target = match.group("target").strip()
        if not target or target.startswith("#") or re.match(r"^[a-zA-Z][a-zA-Z0-9+.-]*:", target):
            continue
        target_path = target.split("#", 1)[0].split("?", 1)[0]
        if not target_path:
            continue
        resolved = (skill_dir / unquote(target_path)).resolve()
        try:
            resolved.relative_to(skill_dir.resolve())
        except ValueError:
            # Parent-relative skill links are valid when they remain inside the shared repository.
            try:
                resolved.relative_to(root.resolve())
            except ValueError:
                errors.append(f"{skill_dir.name}: linked resource escapes repository: {target}")
                continue
        if not resolved.exists():
            errors.append(f"{skill_dir.name}: missing linked resource {target}")

    return skill_dir.name.split("-", 1)[0], name, description


def validate_strict_layout(root: Path, skills: list[Path], errors: list[str]) -> None:
    expected = {f"{skill.name}/SKILL.md" for skill in skills}
    discovered: set[str] = set()
    for path in root.rglob("SKILL.md"):
        relative = path.relative_to(root)
        if relative.parts and relative.parts[0].startswith("_"):
            continue
        discovered.add(relative.as_posix())
    unexpected = sorted(discovered - expected)
    missing = sorted(expected - discovered)
    for path in unexpected:
        errors.append(f"Strict mode: SKILL.md exists outside a top-level active skill folder: {path}")
    for path in missing:
        errors.append(f"Strict mode: active skill entrypoint is missing: {path}")


def render_index(catalog: list[tuple[str, str, str, str]]) -> str:
    rows = []
    for domain, name, description, path in sorted(catalog, key=lambda item: (item[0], item[1])):
        safe_description = description.replace("|", r"\|")
        rows.append(f"| {domain} | {name} | {safe_description} | {path} |")
    suffix = "\n".join(rows)
    return INDEX_HEADER + suffix + ("\n" if rows else "")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parent.parent)
    parser.add_argument("--strict", action="store_true", help="reject SKILL.md files outside active top-level skill folders")
    parser.add_argument("--check-index", action="store_true", help="check that SKILLS_INDEX.md matches generated content without modifying it")
    args = parser.parse_args()

    root = args.root.resolve()
    if not root.is_dir():
        print(f"ERROR: repository root does not exist: {root}", file=sys.stderr)
        return 2

    skills = active_skill_directories(root)
    errors: list[str] = []
    if not skills:
        errors.append(f"No active skill folders containing SKILL.md were found under {root}")

    catalog = []
    for skill in skills:
        result = validate_skill(root, skill, errors)
        if result is not None:
            domain, name, description = result
            catalog.append((domain, name, description, f"{skill.name}/SKILL.md"))

    if args.strict:
        validate_strict_layout(root, skills, errors)

    if errors:
        for error in errors:
            print(f"ERROR: {error}", file=sys.stderr)
        print(f"Validation failed with {len(errors)} error(s).", file=sys.stderr)
        return 1

    expected_index = render_index(catalog)
    index_path = root / "SKILLS_INDEX.md"
    if args.check_index:
        if not index_path.is_file():
            print("ERROR: SKILLS_INDEX.md is missing; run the validator without --check-index to generate it.", file=sys.stderr)
            return 1
        actual_index = index_path.read_text(encoding="utf-8-sig")
        if actual_index != expected_index:
            print("ERROR: SKILLS_INDEX.md is out of date; run python _scripts/validate_and_index.py --strict.", file=sys.stderr)
            return 1
        print(f"Validated {len(skills)} active skills; SKILLS_INDEX.md is current.")
        return 0

    index_path.write_text(expected_index, encoding="utf-8", newline="\n")
    print(f"Generated SKILLS_INDEX.md with {len(catalog)} skills.")
    print(f"Validated {len(skills)} active skills under {root}.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
