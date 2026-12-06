---
name: workflow-requirements-grill
description: Surface hidden edge cases, ambiguous contracts, and implicit constraints before writing implementation plans or code for underspecified requests.
---

# Requirements Interrogation

Resolve high-rework ambiguity before designing or editing code. Interview the problem, not the user: inspect the repository first and ask only questions it cannot answer.

- **Activate when:** a broad or underspecified request leaves choices that could change architecture, schemas, permissions, persistence, or user-visible behavior.
- **Boundary / Pair with:** Clarifies what to build before workflow-spec-planner determines how to build it. Skip for clear, narrow, bounded requests.

## Interrogation protocol

1. Inspect repository schemas, routes, conventions, configuration, prior decisions, and existing tests before asking questions.
2. Identify assumptions and decision points. Separate facts, assumptions, preferences, and unresolved constraints.
3. Ask one high-value question at a time when the answer changes the next question. For independent decisions, batch up to 3–5 concise questions.
4. Challenge vague answers respectfully: request a concrete example, boundary, priority, or tradeoff. Offer a recommended default and explain its consequence.
5. Explore unhappy paths, data lifecycle, concurrency, permissions, compatibility, operational constraints, and explicit non-goals.
6. Stop when remaining uncertainty is low-risk or the user authorizes defaults. Do not interrogate for completeness or turn the interview into an approval bottleneck.
7. Summarize decisions and assumptions before planning or implementation; preserve the user's explicit choices.

Read [references/requirements-question-bank.md](references/requirements-question-bank.md) for question patterns and decision-tree prompts.

## Output contract

Return a Clarified Requirements & Decision Record: confirmed requirements, explicit non-goals, high-impact questions and answers, recommended defaults accepted or rejected, repository facts, assumptions, and unresolved risks.