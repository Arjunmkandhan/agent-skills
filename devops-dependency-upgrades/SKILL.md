---
name: devops-dependency-upgrades
description: Plan and execute dependency, framework, and toolchain upgrades safely with changelog review, lockfile hygiene, and regression verification.
---

# Dependency and Toolchain Upgrades

Treat dependency bumps as behavioral and supply-chain changes, not mechanical version edits.

- **Activate when:** upgrading frameworks, SDKs, language runtimes, build tools, libraries, or resolving transitive conflicts and security advisories.
- **Boundary / Pair with:** Use devops-docker-cloud for container/CI infrastructure changes and sec-vulnerability-audit for a deeper authorized security review.

## Upgrade workflow

1. Audit manifests, lockfiles, runtime/SDK constraints, supported platforms, and current advisories.
2. Read official release notes and migration guides; map breaking changes and altered defaults to actual call sites.
3. Group tightly coupled packages, but isolate high-risk major upgrades from feature changes.
4. Regenerate lockfiles with the owning package manager; never hand-edit generated hashes.
5. Resolve peer/transitive conflicts and native ABI/runtime compatibility explicitly.
6. Run clean builds, type/lint checks, unit/integration tests, platform checks, and dependency/license audits.
7. Document rollback and compatibility limits.

Read [references/upgrade-and-validation-checklist.md](references/upgrade-and-validation-checklist.md) for pre/post-upgrade gates.

## Output contract

Return an Upgrade Compatibility Report: old/new versions, release-note changes addressed, lockfile/build/test/audit results, supported runtime matrix, known risks, and rollback instructions.