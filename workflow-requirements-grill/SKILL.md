---
name: workflow-requirements-grill
description: Surface hidden edge cases, ambiguous contracts, and implicit constraints before writing implementation plans or code for underspecified requests.
---

# Requirements Interrogation

Resolve high-rework ambiguity before designing or editing code.

- **Activate when:** a broad or underspecified request leaves choices that could change architecture, schemas, permissions, persistence, or user-visible behavior.
- **Boundary / Pair with:** Clarifies what to build before workflow-spec-planner determines how to build it. Skip for clear, narrow, bounded requests.

## Interrogation protocol

1. Inspect repository schemas, routes, conventions, and configuration before asking questions.
2. Ask only about ambiguity whose answer materially changes design, risk, or acceptance.
3. Ask 3–5 concrete questions at most; pair each with a recommended default.
4. Cover scope/non-goals, data lifecycle and bounds, failure/concurrency behavior, permissions/tenancy, and compatibility.
5. Once blocking answers are known—or the user authorizes reasonable defaults—record decisions and proceed. Do not create an unnecessary approval gate.

Read [references/requirements-question-bank.md](references/requirements-question-bank.md) for domain-specific prompts and phrasing.

## Output contract

Return a Clarified Requirements & Decision Record: unresolved high-impact questions with recommended defaults, confirmed requirements, explicit non-goals, repository facts, and low-risk assumptions.