# E2E Test Boundaries

Cover a journey in-browser when routing, authentication, browser APIs, client/server integration, or user-visible behavior is the risk. Keep pure transformation logic and complex state transitions in unit/integration tests instead.

Flake triage order: unstable test data, incorrect readiness assumption, shared-state leak, external dependency, browser/resource contention, then product race. Capture trace and DOM/network evidence before retrying.
