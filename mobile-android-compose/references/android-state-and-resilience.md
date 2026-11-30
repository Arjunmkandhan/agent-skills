# State and Resilience Choices

- Composable-local state: transient visual state with one owner.
- ViewModel state: screen state that should survive configuration change.
- Saved state: small, serializable user-visible inputs/navigation data needed after process recreation.
- Repository/database: durable domain data, cache, queued work, or offline changes.

Events that must not replay as UI should not be stored as persistent render state. Navigation and permission requests need explicit lifecycle-aware handling. Test process recreation separately from rotation; they exercise different guarantees.
