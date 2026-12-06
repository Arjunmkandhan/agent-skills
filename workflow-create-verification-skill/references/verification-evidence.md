# Verification evidence standards

## User-path proof

A useful verification journey:
1. Starts from a documented, reproducible state.
2. Uses the same surface and interaction a user would use.
3. Performs a meaningful action.
4. Observes the resulting state and relevant side effects.
5. Records enough evidence for another agent to reproduce the result.

Avoid testing only internal setters, test-only endpoints, mocks that bypass the production boundary, or implementation details that do not prove the user experience.

## Evidence types

Use the evidence that matches the surface:
- Web: screenshots, browser console/network observations, route and accessibility state.
- CLI/TUI: exact command, input transcript, output, exit code.
- API/service: request/response, logs, persisted state, queue or event effects.
- Desktop/mobile: screenshots or recordings, device/emulator details, lifecycle and permission state.
- Data systems: before/after records or queries, migrations, idempotency and cleanup results.

Capture both the interaction and the result. An end-state screenshot alone may not prove the action succeeded.

## Safety and isolation

- Use test accounts and disposable data.
- Never expose secrets in evidence.
- Do not connect to production or send real messages/payments unless explicitly authorized.
- Reserve unique ports, database names, profiles, and temporary directories per run.
- Cleanup only resources created by the current run.
- Preserve evidence after teardown and avoid storing generated runtime state in shared skill libraries.

## Feature map shape

For each journey document:
- **Sub-features**
- **How to reach it (user POV)**
- **Driving it with the project harness**
- **Gotchas**

Record missing prerequisites as a known limitation; do not weaken the expected behavior merely to make a journey pass.
