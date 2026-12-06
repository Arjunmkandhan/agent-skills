---
name: web-react-nextjs
description: Build or review React and Next.js applications with clear server/client boundaries, accessible components, and measured performance.
---

# React and Next.js

- **Activate when:** Building or reviewing React or Next.js routes, rendering, caching, data loading, or server/client boundaries.
- **Boundary / Pair with:** Use ui-frontend-design for visual direction and ui-accessibility-audit for a dedicated accessibility review.


Use the framework's data, rendering, and routing model deliberately. Keep interactive state close to its UI and server-only capabilities off the client boundary.

## Architecture

- Establish the route, rendering, caching, data ownership, and invalidation strategy before adding components. Optimize for correct freshness and failure behavior, not maximum static rendering.
- Default to server-rendered components and move only interactive code to client components. Do not import server credentials, database clients, or privileged utilities across the client boundary.
- Keep state local until multiple consumers demonstrably need coordination. Use URL state for shareable navigation state and validate all external input server-side.
- Design loading, error, empty, unauthorized, and not-found states at route and component boundaries.

## Performance and quality

- Avoid waterfalls with intentional parallel data loading, but retain dependency ordering where it enforces authorization or invariants.
- Use keys, memoization, code splitting, and image optimization based on profiling or a clear render cost; do not cargo-cult them.
- Respect the existing package manager, project routing conventions, and component system.

Read [references/rendering-and-data.md](references/rendering-and-data.md) when choosing rendering, caching, or mutation patterns.

## Verification

- Test production build, direct route navigation, refresh/deep links, error states, and server/client boundary behavior for changed routes.

## Output contract

Return a React/Next.js Change Summary containing route/rendering boundaries, data/cache behavior, client/server separation, error/loading states, and production-build/navigation verification.
