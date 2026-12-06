---
name: workflow-debugger
description: Diagnose and fix software defects through reproducible evidence, root-cause analysis, narrowly scoped changes, and regression verification.
---

# Debugging Workflow

- **Activate when:** Investigating a local application or code defect that needs reproduction, root-cause analysis, and a narrow fix.
- **Boundary / Pair with:** Use workflow-ci-triage for remote CI and PR feedback; use workflow-safe-refactoring when the task changes structure rather than fixing behavior.


Turn symptoms into a reliable reproduction before modifying code whenever feasible. A passing guess is not a diagnosis.

## Investigation

- Capture expected versus actual behavior, environment, inputs, timing, frequency, recent changes, and relevant logs/stack traces. Protect secrets and personal data in artifacts.
- Reduce to the smallest failing path, then inspect the boundary where observed state diverges from expected state.
- Form a falsifiable hypothesis, gather evidence that could disprove it, and distinguish root cause from downstream error handling.
- Change the smallest responsible layer. Avoid drive-by refactors while the causal chain is still uncertain.
- Add a regression test or another durable guard at the appropriate layer when the defect can recur.

Read [references/debug-evidence.md](references/debug-evidence.md) for a compact evidence record and common failure modes.

## Verification

- Prove the reproduction fails before the fix when possible, passes afterward, and run focused neighboring checks for regressions.

## Output contract

Return a Root-Cause & Fix Report containing reproduction, expected/actual behavior, confirmed cause and evidence, minimal change, regression test, commands/results, and unresolved uncertainty.
