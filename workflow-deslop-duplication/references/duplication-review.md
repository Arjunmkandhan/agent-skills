# Duplication review guide

## What counts as meaningful duplication

Inspect semantic similarity across:
- Business rules and validation conditions.
- Data transformations, serialization, and parsing.
- Retry, timeout, authorization, and error-handling policies.
- UI state transitions and repeated interaction patterns.
- Test setup and fixtures that encode the same scenario.
- Configuration copied across packages or environments.

Textual similarity is a lead, not proof. Confirm that the code has matching purpose, contract, side effects, and expected evolution.

## Investigation sequence

1. Establish the base branch and changed-file scope.
2. Read repository guidance and inspect each candidate in context.
3. Search call sites to identify the actual canonical owner.
4. Compare behavior, edge cases, dependencies, and tests.
5. Choose reuse, extraction, intentional duplication, or defer.
6. Validate behavior and scan again.

## Decision rules

Extract or reuse when the copies represent one concept with the same invariant and are expected to evolve together.

Keep separate when:
- Similar logic serves different domain concepts.
- Coupling the modules would cross a meaningful ownership boundary.
- A shared abstraction would require flags or optional branches for unrelated cases.
- The duplication is tiny and clearer inline.

Do not make an abstraction solely to lower a duplication percentage.

## Deslop integration

When available, Deslop can scan the repository and rank duplicate clusters, produce JSON/text/HTML reports, and optionally detect semantic clones with configured local embeddings. Use the installed version's `--help` and repository configuration as the source of truth. Example invocation from Deslop documentation:

```bash
deslop . --output ./report
```

Do not install tools, upload source code, enable remote services, or change repository configuration without authorization. Treat generated reports as potentially large or sensitive; store them outside tracked source unless the project explicitly keeps reports.
