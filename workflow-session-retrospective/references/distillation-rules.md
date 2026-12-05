# Distillation Rules

## Keep
- Verified couplings between modules, schemas, routes, generated contracts, or tests.
- Build/test behavior confirmed by a command or reproducible observation.
- Invariants whose violation caused a real defect or failure.
- Exact entry points and stable commands that reduce rediscovery.

## Reject
- Routine chronology or session diary content.
- Speculation and unverified opinions.
- Generic framework syntax and duplicate rules.
- Secrets, credentials, personal data, raw stack traces, and deleted paths.

## Atomic rule format
- [Area] Do X rather than Y because <verified reason> (path/to/file).
