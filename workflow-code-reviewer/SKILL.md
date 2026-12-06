---
name: workflow-code-reviewer
description: Review code changes for correctness, regressions, security-relevant behavior, and maintainability; return prioritized, evidence-based findings.
---

# Code Review

- **Activate when:** Reviewing a diff, pull request, or implementation for correctness, regressions, security, and maintainability.
- **Boundary / Pair with:** Use workflow-ci-triage for remote pipeline failures and PR thread resolution; use workflow-safe-refactoring when the requested change is primarily structural.


Review the actual change in its repository context. Prioritize defects that matter to users or operators over style preferences.

## Review method

- Read the task, diff, nearby code, relevant tests, and configuration. Identify behavior that changed, the invariants it depends on, and callers affected by it.
- Trace inputs, authorization, state transitions, error handling, concurrency, resource lifecycle, and compatibility boundaries where relevant.
- Report a finding only when the code and a plausible execution path support it. Name the location, consequence, triggering condition, and a practical correction.
- Classify severity by realistic impact and likelihood. Separate must-fix findings from optional improvements and avoid substituting a rewrite for a review.
- Respect scope: do not request unrelated refactors or invent requirements absent from the task or established conventions.

Read [references/review-findings.md](references/review-findings.md) when formatting review output or judging evidence.

## Verification

- Run focused checks when available. If checks cannot run, state exactly what remains unverified and why.

## Output contract

Return prioritized Code Review Findings with file/line evidence, trigger conditions, user/operator impact, severity, recommended correction, and checks run; state explicitly when no actionable findings were found.
