---
name: workflow-spec-planner
description: Turn non-trivial software requests into an evidence-based implementation plan with scope, decisions, risks, and verifiable acceptance criteria.
---

# Specification and Planning

Plan enough to remove important ambiguity without replacing the user's product decisions or adding an approval gate they did not request.

## Planning method

- Establish the goal, users, current behavior, constraints, non-goals, affected systems, and evidence available in the repository.
- Separate facts from assumptions. Ask a concise question only when an unresolved choice would materially change the result or risk.
- Propose the smallest coherent design: boundaries, data/control flow, API or UI contracts, persistence, failure modes, security/privacy implications, rollout, and rollback where relevant.
- Break work into independently verifiable steps tied to files/components and acceptance criteria. Name dependencies and sequencing, not superficial task counts.
- State alternatives and tradeoffs only when a real decision remains; make a recommendation with its basis.

Read [references/plan-template.md](references/plan-template.md) for substantial features, migrations, or cross-service changes.

## Verification

- Cross-check the plan against actual call sites, tests, schemas, and repository conventions before presenting it as implementation-ready.
