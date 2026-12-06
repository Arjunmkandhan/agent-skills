# Dependency Upgrade and Validation Checklist

## Before upgrading

- Confirm the working tree and isolate dependency changes from feature work.
- Record current versions, lockfiles, runtime/OS/SDK targets, and supported CI matrix.
- Read official release notes, deprecation notices, migration guides, and security advisories.
- Identify breaking APIs, altered defaults, peer constraints, native ABI changes, and license changes.
- Choose a small upgrade batch and a rollback point.

## During the upgrade

- Use the owning package manager to update manifests and regenerate lockfiles.
- Do not manually edit integrity hashes or generated dependency metadata.
- Resolve version conflicts deliberately; do not hide them with force/legacy-peer flags without documenting the compatibility risk.
- Keep environment-specific configuration and secrets out of the repository.

## After upgrading

- Build from a clean checkout using supported runtimes and platforms.
- Run type checks, lint, unit/integration tests, packaging, bundling, shrinker, or native build checks as applicable.
- Exercise critical paths such as serialization, database drivers, authentication/cryptography, and native bindings.
- Run dependency vulnerability and license checks; compare findings against the baseline.
- Record any deferred checks and exact rollback procedure.