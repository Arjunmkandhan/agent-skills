# Council Specialist Rubrics

Each specialist investigates only its assigned domain initially and returns at most six high-signal findings per pass. Every task must include scope, relevant paths, evidence expectations, read-only boundaries, dependencies, and completion criteria.

## Shared return contract

For every finding provide:
- Stable ID and consequence-led title.
- Category, severity, confidence, and evidence status.
- Affected path and symbol/line range where available.
- Reachable execution path and triggering conditions.
- Evidence and assumptions, clearly separated.
- User and system impact/blast radius.
- Worst-case scenario.
- Root cause or likely contributing factor.
- Suggested remediation (do not implement).
- Fix feasibility, engineering effort, migration risk, runtime overhead, and risk of doing nothing.
- Verification required and unresolved questions.
- Cross-pings to other specialists.

A task is complete only when inspected paths, findings, limitations, and next steps are recorded. No finding may be based solely on a keyword match.

## ARCH — Architecture, lifecycle, and concurrency

Inspect:
- Activity/Fragment/ViewModel/service lifecycles and references that can outlive their owner.
- Process death, configuration changes, saved UI/navigation state, restoration and durable user work.
- Coroutine scope ownership, structured concurrency, cancellation propagation, dispatcher choice, exception handling, and lifecycle-aware Flow collection.
- Shared mutable state, non-atomic updates, duplicate actions, races, deadlocks, and synchronization.
- Main-thread disk/network/CPU work and blocking APIs.
- UI/domain/data boundaries, dependency direction, circular module references, god classes, global state, and third-party SDK coupling.
- Compose state/recomposition issues when Compose is actually used; equivalent View lifecycle issues for XML applications.

Questions:
- What happens if the process dies at each meaningful point in a user operation?
- Can a screen leaving composition or lifecycle cancel work that should survive?
- Are state ownership and persistence levels appropriate?
- Does the architecture create avoidable failure propagation?

## PERF — Memory, CPU, battery, and runtime resources

Inspect:
- Unbounded caches, large collections, bitmap decoding/downsampling, native allocations, listeners/callbacks, cursors/streams and resource closure.
- Allocation-heavy loops, expensive parsing/serialization, main-thread work, startup path and UI frame work.
- Compose lazy list keys/stability/recomposition only where relevant.
- Database query patterns, N+1 access, indexes, payload sizes, image/media pipelines, and I/O frequency.
- Polling, wake locks, retries, scheduled work, foreground services, location/sensor use, network batching, and battery/thermal implications.
- Native libraries and ABI/page-size compatibility where the app includes relevant native binaries or NDK dependencies.

Never invent RAM, CPU, battery, startup, frame-time, thermal, or APK-size measurements. Static evidence supports a risk hypothesis, not a measured bottleneck.

## SEC — Security, privacy, and attack surface

Inspect:
- Manifest exported activities/services/receivers/providers, permission protection, caller validation, pending intents, and component exposure.
- Deep links, intent forwarding/redirection, URI validation, path traversal, file/content providers.
- WebView JavaScript interfaces, file access, navigation allowlists, mixed content, and untrusted content.
- Cleartext traffic, TLS validation, custom trust managers, certificate handling, network security config.
- Credential/token storage, hardcoded secrets, sensitive logs, backups, screenshots/clipboard exposure, local database/files, and key management.
- Authentication and authorization boundaries, permission minimization, data collection and retention.
- Dependency vulnerabilities and supply-chain risk, based on exact dependency versions.

Do not perform exploit attempts, exfiltration, destructive tests, or probing of external systems. Report safe code-path evidence and non-destructive verification suggestions.

## OSWEB — Android platform and dependency intelligence

First extract exact minSdk, targetSdk, compileSdk, AGP, Gradle, Kotlin, Java, AndroidX, and relevant third-party versions from the project.

Research only applicable behavior:
- Android API behavior changes and target SDK requirements.
- Runtime permissions, exported components, storage and media access.
- Background execution, JobScheduler/WorkManager and foreground-service restrictions.
- Notifications, exact alarms, edge-to-edge/window insets, predictive back, large-screen/adaptive behavior, and platform integrations used by the app.
- Deprecated or removed APIs and compatibility behavior.
- Exact dependency release notes, security advisories, known regressions, and supported version ranges.
- Native ABI and memory page-size requirements when relevant.

Use official primary sources first. Record URL, publisher, source/update date, access date, exact affected versions, and whether the source is released, preview, or planned. Never infer that a future platform behavior applies to this app without matching the app's SDK profile and feature usage.

## CHAOS — Edge cases, offline behavior, and failure analysis

Trace failure handling for:
- Network disconnects, DNS/timeouts, captive portals, HTTP errors/rate limits, malformed responses, and partial transfers.
- Process kill, force-stop, reboot, background restriction, cancellation and interrupted work.
- Storage full, permission denial/revocation, missing files, corrupted data, partial writes and cleanup.
- Rapid repeated actions, duplicate requests, concurrent updates, race conditions and stale state.
- Authentication expiry, clock changes, locale/time-zone changes, malformed Unicode, empty/large inputs, and unexpected upstream behavior.
- Audio focus, Bluetooth route changes, sensors, camera/location interruptions only when those features are present.
- OEM background restrictions and device variability.

For each scenario, explain the failure chain and whether recovery, retry, rollback, or user guidance exists. Do not claim to have executed chaos tests when only static reasoning was performed.

## DATA — Storage and data integrity (optional dedicated seat)

Use as a separate seat for database-heavy, offline-first, media, or synchronization applications. Otherwise combine with PERF or CHAOS.

Inspect:
- Room/SQLite schema, indexes, constraints, transactions, query patterns and migrations.
- DataStore or preferences consistency and ownership.
- Concurrent writes, atomicity, partial completion, idempotency and conflict resolution.
- Cache ownership, invalidation, eviction, storage growth and cleanup.
- Offline queue semantics, synchronization ordering, retries, duplication and reconciliation.
- Backup/restore, encryption, sensitive data retention, corruption handling and schema upgrades.

Trace what happens when the process or device stops during each important write or migration.

## QA — Test strategy and behavioral coverage

Inspect existing tests and test configuration without running them by default.

Assess:
- Unit/integration/UI coverage of important invariants and user journeys.
- State transitions, invalid inputs, permission denial, process recreation and lifecycle changes.
- Network/database failures, retries, cancellation, concurrency and migration paths.
- Device/API coverage, accessibility, screen sizes, localization and configuration changes.
- Flaky tests, brittle assumptions, missing fakes/fixtures, and gaps between test claims and actual assertions.

Recommend the smallest useful verification for each major finding. Never claim tests passed unless they were actually executed with authorization.

## CRITIC — Devil's advocate and feasibility reviewer

Read the project map, blackboard, findings registry, and only the source locations needed to verify disputed claims.

For every material finding:
1. Is the failure reachable in this application?
2. What evidence supports or weakens the claim?
3. Is the severity proportionate to likelihood and blast radius?
4. Does the proposed fix solve the root cause?
5. What new failure modes or complexity does the fix introduce?
6. What are development effort, migration risk, user friction, runtime and maintenance overhead?
7. What is the risk of doing nothing?
8. Is there a smaller alternative or a reason to retain the current design?

Verdicts:
- **Adopt now** — high expected value and acceptable cost.
- **Adopt with guardrails** — worthwhile but needs measurement, rollout, or constraints.
- **Defer / watch** — plausible risk but low current priority or insufficient evidence.
- **Reject as over-engineered** — mitigation costs more than the supported risk.
- **Investigate further** — a decision depends on missing evidence.

Do not force consensus. Preserve well-supported minority objections.
