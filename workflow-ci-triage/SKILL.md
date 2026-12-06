---
name: workflow-ci-triage
description: Diagnose failing CI pipelines and resolve pull request review comments systematically without downloading bloated logs or introducing regressions.
---

# CI Triage and PR Review Resolution

Separate infrastructure flakes from code regressions before editing.

- **Activate when:** GitHub Actions or another CI check fails, a build passes locally but fails remotely, or a pull request has multiple review threads to resolve.
- **Boundary / Pair with:** Use workflow-debugger for local runtime defects; pair with workflow-git-release for commit hygiene and PR summaries.

## CI failure triage

1. Identify the workflow run, failed job/step, exit code, and commit SHA. Fetch only the failed step's relevant log tail or error summary.
2. Classify the failure as a code/test regression, environment or configuration drift, or transient runner/upstream infrastructure failure.
3. Reproduce with the exact CI command and matching toolchain before editing where feasible.
4. Fix the root cause; never weaken assertions, skip checks, suppress non-zero exits, or blindly rerun an unexplained failure.

Read [references/ci-failure-taxonomy.md](references/ci-failure-taxonomy.md) for matrix, runner, network, and permission failure patterns.

## PR review resolution

1. Read all open review threads and group comments by root cause or shared file.
2. Validate each requested change against callers, invariants, and tests; explain a decline with concrete evidence.
3. Apply cohesive fixes, run focused local checks, and push only the intended changes.
4. Distinguish local verification from remote checks that still await GitHub execution.

Read [references/pr-review-resolution.md](references/pr-review-resolution.md) for prioritization and thread-response rules.

## Output contract

Return a Failure Classification & Resolution Report: run/job/step and commit, failure category and evidence, files changed, local commands/results, per-thread disposition, and remote CI status.