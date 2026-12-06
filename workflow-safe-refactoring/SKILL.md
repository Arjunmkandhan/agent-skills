---
name: workflow-safe-refactoring
description: Restructure code, modules, and internal interfaces safely without changing observable behavior, using characterization tests and incremental steps.
---

# Safe Refactoring

Change internal structure while preserving externally observable behavior.

- **Activate when:** extracting services/interfaces, splitting large modules, renaming shared symbols, replacing legacy patterns, or moving responsibilities across layers.
- **Boundary / Pair with:** Use workflow-debugger for behavioral defects and test-tdd-unit for characterization tests. Keep feature changes and bug fixes separate from pure refactoring.

## Mandatory strategy: Expand -> Migrate -> Contract

1. Map call sites, dynamic/reflection references, serialization contracts, tests, build targets, and external APIs.
2. Run existing tests; add characterization tests for important uncovered behavior before restructuring.
3. Expand: introduce the new interface or implementation alongside the old path without breaking callers.
4. Migrate: move callers in small, compiling, test-passing slices while both paths remain compatible.
5. Contract: remove shims and old code only after proving no active caller remains.
6. Preserve wire formats, database schemas, CLI flags, and public APIs unless a breaking change is explicit.

Read [references/expand-migrate-contract.md](references/expand-migrate-contract.md) for seam extraction and stop conditions.

## Output contract

Return a Refactoring Plan & Behavior-Preservation Record: call-site inventory, Expand/Migrate/Contract steps, compatibility checks, characterization/regression tests and results, and any behavior changes explicitly separated from the refactor.