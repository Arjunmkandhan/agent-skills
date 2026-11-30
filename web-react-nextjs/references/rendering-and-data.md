# Rendering and Data Decisions

- Server-render when data/credentials stay server-side or the initial view benefits from server delivery.
- Client-render only for browser APIs, interactive state, or live client behavior; pass minimal serializable data across the boundary.
- Cache based on data ownership and freshness requirements. Mutations must invalidate or revalidate the views that show the changed state.
- Authorize before revealing privileged data or initiating dependent fetches. Treat route parameters, search params, cookies, and form input as untrusted.
- Keep route-level loading/error/not-found boundaries close to the failure surface users experience.
