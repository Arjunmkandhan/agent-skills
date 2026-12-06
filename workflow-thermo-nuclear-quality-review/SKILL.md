---
name: workflow-thermo-nuclear-quality-review
description: Perform a rigorous structural code-quality review focused on maintainability, abstractions, complexity growth, file size, and architectural fit.
---

# Thermo-Nuclear Code Quality Review

- **Activate when:** The user requests a deep, strict, ambitious code-quality review of a diff, branch, module, or codebase.
- **Boundary / Pair with:** Pair with workflow-code-reviewer for correctness and security findings; use architecture-system-design for system-level tradeoffs and workflow-safe-refactoring for approved implementation.

Review behavior and structure separately. A change can pass tests and still make the codebase materially harder to understand or evolve.

## Review principles

- Inspect the diff in repository context, including callers, tests, conventions, and module ownership.
- Seek structural simplifications that remove concepts, branches, layers, or special cases while preserving behavior.
- Treat ad-hoc conditionals, scattered feature flags, duplicated policy, and cross-layer leakage as design concerns when evidence supports them.
- Challenge abstractions that add indirection without improving cohesion, leverage, or testability.
- Prefer direct, boring, explicit code over magic, needless generic mechanisms, and wrapper-on-wrapper designs.
- Examine type boundaries: unexplained casts, unsafe types, excess optionality, and inconsistent contracts.
- Check whether independent work is unnecessarily serialized and whether related updates can be made atomic.
- Consider file growth, but do not treat a fixed line count as an automatic defect. Explain the actual navigation, cohesion, or reviewability cost.
- Respect intentional project conventions and ADRs unless the change creates concrete friction that justifies reconsideration.

## Review workflow

1. Establish scope and baseline; inspect changed files and surrounding modules.
2. Trace important flows and invariants through entry points, domain logic, persistence, and side effects.
3. Identify the highest-impact structural regressions and simplification opportunities.
4. Validate each finding against a plausible execution or maintenance scenario.
5. Rank findings by severity and leverage. Avoid cosmetic noise and speculative rewrites.
6. Suggest the smallest structural correction that meaningfully reduces complexity.
7. Run focused checks when safe and available; never claim unrun checks passed.

Read [references/quality-review-checklist.md](references/quality-review-checklist.md) before finalizing a substantial review.

## Output contract

Return ranked Quality Findings with file/line evidence, the structural cost, concrete simplification, severity, and verification status. Separate blockers from optional opportunities; explicitly state when no high-confidence structural findings exist.
