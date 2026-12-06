# Architecture deepening guide

## Working vocabulary

- **Module:** a cohesive owner of a concept or responsibility.
- **Interface:** the stable surface callers need to understand.
- **Depth:** how much useful behavior a module owns relative to the complexity of its interface.
- **Seam:** a place where behavior can be substituted, tested, or changed without disturbing unrelated code.
- **Adapter:** translation at an external or volatile boundary.
- **Locality:** how much of a concept can be understood and changed in one place.
- **Leverage:** how many callers or future changes benefit from one focused improvement.

## Signals worth investigating

- Callers coordinate several internal steps that should have one owner.
- A module exposes many low-level details instead of one domain operation.
- Tests require extensive mocking because the real behavior is not reachable through a stable interface.
- A concept is duplicated across modules or layers.
- Change requests repeatedly require edits across many files.
- Similar modules diverge without an intentional domain distinction.

## Candidate evaluation

Score qualitatively (high/medium/low) for:
- **Impact:** user-facing reliability, delivery speed, or operational simplicity.
- **Frequency:** how often the affected area changes.
- **Confidence:** strength of evidence from code, history, and tests.
- **Cost/risk:** migration effort and chance of behavior change.

Prefer opportunities with high impact, frequent change, strong evidence, and bounded risk.

## Report template

For each opportunity include:
- Name and affected files/modules.
- Current friction with a concrete example.
- Proposed deeper ownership and narrower interface.
- Deletion test: what wrappers, branches, call-site knowledge, or duplicate logic disappears?
- Test strategy and new/retained seams.
- Migration steps and rollback considerations.
- Confidence and unresolved questions.

Do not confuse an attractive diagram with evidence. Cite code paths and observed change patterns.
