# PR Review Resolution Protocol

## Prioritization

1. Blocking correctness, security, concurrency, and data-loss defects.
2. API/data contract compatibility and missing regression coverage.
3. Maintainability, clarity, and documentation synchronization.

## Thread workflow

- Read every unresolved thread before editing; merge comments that identify the same root cause.
- Map each thread to the relevant code path, invariant, and test.
- Mark a request fixed only after the change is present and focused verification passes.
- Decline or defer a request when evidence shows it is incorrect or outside scope; explain the reason in the thread.
- Re-check thread state and the final diff after pushing.

## Guardrails

- Do not create noisy micro-commits for overlapping feedback.
- Do not force-push or rewrite shared history unless explicitly authorized and allowed by repository policy.
- Do not claim remote CI passed based only on local checks.
- Report unresolved threads and checks still pending.