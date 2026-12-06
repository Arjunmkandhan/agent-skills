---
name: workflow-git-release
description: Prepare branches, commits, pull requests, and releases with reviewable scope, accurate change communication, and recoverable delivery steps.
---

# Git and Release Workflow

- **Activate when:** Preparing branches, commits, pull requests, releases, or rollback-aware delivery changes.
- **Boundary / Pair with:** Use workflow-ci-triage for failing remote checks and review threads; use devops-dependency-upgrades for standalone dependency changes.


Make changes easy to understand, test, deploy, and revert. Follow the repository's existing conventions before imposing a new one.

## Change management

- Inspect status and existing work before editing. Preserve unrelated user changes and do not rewrite shared history without explicit authorization.
- Keep commits coherent and buildable where practical. Describe the behavior change and intent; use conventional commits only when the repository already requires them.
- In a pull request, include the user-facing impact, implementation notes that aid review, validation actually run, rollout/rollback considerations, and linked issue context when supplied.
- For releases, identify compatibility risks, migrations, configuration changes, feature flags, observability, and the rollback path before proceeding.
- Never put secrets, generated local state, or unrelated formatting churn into a commit merely to make it look complete.

Read [references/release-readiness.md](references/release-readiness.md) when preparing a production release or an irreversible migration.

## Verification

- Confirm the diff contains only intended changes and that the documented validation corresponds to the final commit/artifact.

## Output contract

Return a Release Summary containing branch/commit/PR or release identifiers, intended change scope, validation actually run, rollout/rollback notes, and unresolved remote checks.
