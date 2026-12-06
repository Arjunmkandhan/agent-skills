# Structural quality review checklist

## Complexity and flow
- Did this add special cases to unrelated paths?
- Could a better data/state model remove branches entirely?
- Are there repeated conditionals that reveal a missing canonical rule?
- Is orchestration needlessly sequential or vulnerable to partial updates?

## Module depth and boundaries
- Does each module have a coherent responsibility and a useful interface?
- Is the implementation detail leaking into callers?
- Are domain rules implemented in the layer that owns them?
- Does an abstraction hide complexity or merely relocate it?
- Could removing a wrapper make the flow clearer?

## Types and contracts
- Are input/output shapes explicit and stable?
- Are casts, broad types, nullable flags, or silent fallbacks masking unclear invariants?
- Are errors and exceptional states represented consistently?

## Maintainability
- Did a file grow in a way that harms navigation or cohesion?
- Is logic duplicated instead of reusing an existing canonical helper?
- Are tests aligned with user-visible behavior and module interfaces?
- Are comments explaining why rather than narrating obvious code?

## Evidence threshold

A finding needs:
1. A concrete location.
2. A scenario showing why the structure is costly or risky.
3. A consequence beyond personal style preference.
4. A correction that improves the design without changing intended behavior.

Label uncertain ideas as opportunities, not defects. A passing test suite is evidence of behavior, not proof of good architecture.
