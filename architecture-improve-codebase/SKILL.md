---
name: architecture-improve-codebase
description: Explore architectural friction and propose evidence-backed refactors that deepen modules, improve seams, and increase testability.
---

# Improve Codebase Architecture

- **Activate when:** Asked to assess codebase architecture, identify refactoring opportunities, improve module design, or make the system easier to navigate and test.
- **Boundary / Pair with:** Pair with workflow-requirements-grill to clarify constraints, workflow-safe-refactoring to implement a selected change, and workflow-code-reviewer to inspect the diff.

Find a small number of high-leverage changes that make future work easier. Do not produce a generic list of design-pattern recommendations.

## Process

1. **Scope:** Follow the requested subsystem. Otherwise inspect repository guidance, recent history, changed areas, and recurring hotspots before widening the search.
2. **Learn the domain:** Read relevant glossary, ADRs, architecture docs, tests, and established naming. Preserve domain language.
3. **Explore friction:** Look for shallow modules, scattered knowledge, unclear ownership, duplicated policy, awkward test seams, excessive call-site coordination, and dependencies that leak implementation details.
4. **Test the hypothesis:** For each candidate ask whether removing a wrapper/module would concentrate complexity or whether a deeper module could own the behavior behind a simpler interface.
5. **Propose:** Rank candidates by user impact, frequency of change, confidence, and implementation cost. Include files, current friction, proposed ownership/interface change, risks, and how tests become simpler.
6. **Discuss before broad refactoring:** Present options and tradeoffs. Do not invent new interfaces or rewrite large areas before the user selects a direction.
7. **Implement only when asked:** Make incremental changes, preserve behavior, add characterization/regression tests, and re-evaluate the architecture after each step.

Use a visual report only when the environment supports creating and opening one; otherwise provide a clear Markdown report with Mermaid diagrams where useful.

Read [references/architecture-deepening.md](references/architecture-deepening.md) for the evaluation vocabulary and report template.

## Output contract

Return an Architecture Opportunity Report: scope inspected, project guidance consulted, ranked candidates, evidence and affected files, proposed change, expected leverage/testability gain, risks, and recommended first candidate. State explicitly what was not inspected.
