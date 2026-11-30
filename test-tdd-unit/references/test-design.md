# Test Design Guide

- Use a unit test for deterministic policy/logic with controlled collaborators.
- Use an integration test for a real boundary such as SQL, serialization, filesystem, or HTTP framework behavior.
- Use an end-to-end test for a critical user journey across deployed layers.

Fakes should preserve the collaborator's contract and failure modes that matter. Mocks are most useful for asserting an interaction that is itself the contract; otherwise assertions on observable result are less brittle.
