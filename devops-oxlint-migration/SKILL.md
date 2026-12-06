---
name: devops-oxlint-migration
description: Adopt and migrate JavaScript or TypeScript repositories to a strict Oxlint configuration while preserving type-check coverage and reviewable rule changes.
---

# Oxlint Configuration and Migration

- **Activate when:** Setting up Oxlint, adopting Cloudflare's Oxlint preset, replacing ESLint rules, or migrating a JS/TS repository's lint pipeline.
- **Boundary / Pair with:** Pair with devops-dependency-upgrades for toolchain changes and workflow-ci-triage for CI failures.

Use the repository's existing package manager, CI, module system, and lint conventions. Do not blindly copy configuration from another project.

## Setup workflow

1. Inspect package.json, lockfiles, Node version, existing lint/type-check scripts, CI workflows, ignore patterns, and file overrides.
2. Confirm the supported Node/Oxlint versions from the current upstream package documentation before editing.
3. Install only the dependencies required by the selected integration. For Cloudflare's standalone preset, follow the package's current README for `@cloudflare/oxlint-config`, `oxlint`, and the type-aware backend. For Vite+, use its dedicated entrypoint.
4. Configure the preset, environment, ignore patterns, project-specific rules, and scoped overrides. Preserve the existing type-check command: Oxlint alone does not necessarily report TypeScript compiler errors.
5. Establish a passing migration baseline by temporarily disabling only newly failing rules; commit configuration and command changes separately from rule fixes.
6. Re-enable and address one rule at a time. Each rule's code fixes and configuration change should form a reviewable unit. Keep justified exceptions narrowly scoped and documented.
7. Run lint, type checking, tests affected by changes, and the actual CI-equivalent commands.

Read [references/oxlint-migration.md](references/oxlint-migration.md) for setup examples, rule caveats, and migration strategy.

## Guardrails

- Do not add `any`, suppressions, or broad ignores to silence findings.
- Do not remove existing type-check coverage.
- Do not assume an Oxlint upgrade enables or checks every rule category by default.
- Keep rule overrides intentional, scoped, and documented.
- Do not upgrade Node or tooling without checking compatibility and lockfile impact.

## Output contract

Return an Oxlint Migration Report with detected toolchain, chosen integration, files changed, rules enabled/disabled and reasons, lint/type/test/CI results, and remaining migration work.
