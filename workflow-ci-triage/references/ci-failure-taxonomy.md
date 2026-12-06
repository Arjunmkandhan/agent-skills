# CI Failure Taxonomy

| Signal | Likely category | Investigation |
|---|---|---|
| Deterministic compile, lint, type, or assertion failure | Code or test regression | Reproduce the exact CI command locally and inspect the changed boundary |
| One OS/runtime matrix leg fails | Platform or toolchain drift | Check path casing, separators, line endings, native ABI, runtime versions, and conditional steps |
| Exit 137 or 143 | Runner memory pressure or termination | Inspect worker parallelism, memory usage, and timeout configuration before changing code |
| HTTP 429, DNS reset, registry timeout | Upstream or network flake | Verify package URL, credentials, rate limits, cache, and provider health before retrying |
| Missing secret or integration permission error | Workflow permission boundary | Inspect workflow permissions, fork-PR restrictions, and environment secret scope |
| CI fails but a dirty local checkout passes | Local/CI environment mismatch | Check untracked files, local environment variables, stale caches, and lockfile drift |

## Triage record

Capture the workflow/run URL, commit SHA, job and step, exit code, relevant log excerpt, runner/toolchain versions, category, reproduction command, and evidence supporting the classification.

Do not label a failure flaky solely because rerunning it succeeds. Establish a plausible transient dependency and preserve the first failure evidence.