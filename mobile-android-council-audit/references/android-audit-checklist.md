# Android Audit Checklist

Use this as a coverage guide. Select checks that apply to the actual application; do not mechanically report an issue for every checkbox. For each omitted domain, state not applicable, outside scope, insufficient evidence, unsafe to verify, or deferred.

## 1. Project and architecture discovery

- [ ] Native Kotlin, Java, hybrid, or cross-platform boundaries identified.
- [ ] Compose, XML Views, or mixed UI identified.
- [ ] Modules, application entry point, navigation, DI and state ownership mapped.
- [ ] minSdk, targetSdk, compileSdk, AGP, Gradle, Kotlin and Java versions recorded.
- [ ] Manifest permissions, exported components, services, receivers and providers inspected.
- [ ] Dependency catalog, lockfiles, SDKs and native libraries identified.
- [ ] Network, persistence, background work and external-service boundaries mapped.
- [ ] Uninspected and generated/vendor paths recorded.

## 2. Lifecycle, state, and concurrency

- [ ] Activity/Fragment/ViewModel/service lifecycle ownership.
- [ ] Configuration changes and process death.
- [ ] Saved state versus durable persistence.
- [ ] Coroutine scope ownership and structured concurrency.
- [ ] Cancellation propagation and exception handling.
- [ ] Lifecycle-aware Flow/state collection.
- [ ] Shared mutable state and race conditions.
- [ ] Duplicate triggers from rapid taps, recomposition or retries.
- [ ] Main-thread blocking and resource cleanup.
- [ ] Navigation and state restoration after recreation.

## 3. UI and rendering

- [ ] Loading, empty, content, error and retry states.
- [ ] Compose recomposition/stability/lazy keys where applicable.
- [ ] XML View binding and lifecycle cleanup where applicable.
- [ ] Large images, bitmap decoding and media rendering.
- [ ] Long text, large datasets and adaptive layouts.
- [ ] Keyboard, window insets, edge-to-edge and system bars.
- [ ] Accessibility semantics, contrast, touch targets and font scaling.
- [ ] Navigation, back handling and state restoration.

## 4. Memory, CPU, battery, and thermal behavior

- [ ] Unbounded caches and in-memory collections.
- [ ] Activity/view/context leaks, callbacks and subscriptions.
- [ ] Bitmap/native memory and resource closure.
- [ ] Main-thread I/O, parsing, serialization and expensive computation.
- [ ] Excessive allocations, polling, wakeups and background work.
- [ ] Database/network request frequency and batching.
- [ ] Retry loops and backoff behavior.
- [ ] Wake locks, location/sensor usage and foreground services where applicable.
- [ ] Thermal throttling and low-memory behavior considered.
- [ ] Native libraries, ABI and page-size compatibility where applicable.

## 5. Storage and data integrity

- [ ] Room/SQLite schema, constraints, indexes and query patterns.
- [ ] Transaction boundaries and concurrent writes.
- [ ] Migration path from supported historical schemas.
- [ ] Interrupted writes, partial files and temporary-file cleanup.
- [ ] Cache invalidation, eviction and growth limits.
- [ ] Storage exhaustion and permission revocation.
- [ ] Offline queues, ordering, deduplication and conflict resolution.
- [ ] Backup/restore and sensitive-data retention.
- [ ] Corruption detection and recovery behavior.

## 6. Network and external dependencies

- [ ] Connect/read/write timeouts.
- [ ] Cancellation and request lifecycle.
- [ ] Retry/backoff, retry storms and rate limiting.
- [ ] Idempotency and duplicate submission handling.
- [ ] Malformed, oversized and unexpected responses.
- [ ] Captive portals, DNS failures, IPv6-only and intermittent networks where relevant.
- [ ] Pagination, cache freshness and request batching.
- [ ] Authentication refresh and expired credentials.
- [ ] Upstream API/SDK failure and version compatibility.

## 7. Security and privacy

- [ ] Exported components and caller validation.
- [ ] Deep-link and intent validation.
- [ ] PendingIntent mutability and exposure.
- [ ] ContentProvider/FileProvider access controls.
- [ ] WebView configuration and untrusted content.
- [ ] TLS, cleartext traffic and certificate validation.
- [ ] Token/secret storage and hardcoded credentials.
- [ ] Sensitive logs, crash reports, clipboard, screenshots and backups.
- [ ] Permission minimization and runtime denial/revocation.
- [ ] Authentication/authorization enforcement.
- [ ] Dependency advisories and supply-chain exposure.
- [ ] Data collection, retention and deletion behavior.

## 8. Android OS and device compatibility

- [ ] minSdk and targetSdk implications verified.
- [ ] API-gated calls and fallback behavior.
- [ ] Runtime permission and media/storage changes.
- [ ] Background execution and foreground-service requirements.
- [ ] WorkManager/JobScheduler constraints and quotas where relevant.
- [ ] Notification and exact-alarm behavior where relevant.
- [ ] Edge-to-edge, window insets and predictive back where relevant.
- [ ] Large-screen, orientation and resizability behavior.
- [ ] Deprecated APIs and platform changes.
- [ ] OEM battery management and device-specific behavior.
- [ ] Native binary compatibility and supported ABIs.

## 9. Background work and notifications

- [ ] WorkManager versus foreground service versus other mechanism justified.
- [ ] Work persistence, cancellation and retry policy.
- [ ] Duplicate work prevention and unique work semantics.
- [ ] Constraints, quotas and execution limits.
- [ ] Notification permission/channel/foreground notification behavior.
- [ ] Reboot and process recreation behavior.
- [ ] User-visible progress and failure recovery.

## 10. Testing and release quality

- [ ] Critical business invariants covered.
- [ ] Unit/integration/UI tests inspected.
- [ ] Database migration and recovery tests.
- [ ] Permission denial/revocation tests.
- [ ] Offline, retry, cancellation and concurrency tests.
- [ ] Process recreation and background execution tests.
- [ ] Device/API and form-factor coverage.
- [ ] Accessibility and localization coverage.
- [ ] Crash/ANR diagnostics and sensitive-data redaction.
- [ ] Release build, signing, shrinker and dependency update risks reviewed statically.

## 11. Worst-case scenario prompts

Select applicable scenarios and trace the full failure chain:

- Process killed or app force-stopped during a user operation.
- Device reboots during queued/background work.
- Network drops halfway through an upload/download.
- Captive portal returns HTML instead of the expected API response.
- Authentication expires during synchronization.
- API returns 429, 5xx, malformed or oversized data.
- Storage becomes full during export, cache write or database update.
- Permission is denied or revoked after initial setup.
- Database migration fails or old data violates new assumptions.
- User rapidly repeats an action or two operations update the same record.
- Large collection/media file causes memory pressure or long UI work.
- Device enters Doze, battery saver or OEM background restriction.
- Bluetooth/audio focus/device route changes during active media use.
- System clock, time zone or locale changes during scheduled work.
- OS upgrade changes behavior for a permission, service or API used by the app.
- Upstream SDK/API changes or becomes unavailable.

For each selected scenario record: preconditions, triggering event, execution chain, failure consequence, current handling, recovery path, evidence confidence, and verification required.

## 12. Audit coverage accounting

At finalization, report:
- Domains fully inspected.
- Domains partially inspected.
- Domains not applicable.
- Domains deferred due to size/time/token budget.
- Domains not verifiable without runtime execution or external access.

An unchecked item is not a pass. Static analysis does not prove runtime performance or the absence of defects.
