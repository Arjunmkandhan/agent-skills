# Release Operability

Before promotion, identify the immutable image/artifact digest, configuration version, required secrets, migration order, health signal, SLO/error budget impact, and rollback target.

- A readiness check means the instance can receive traffic; a liveness check means it should be restarted. Do not make either depend on an overloaded downstream service without an intentional policy.
- Roll out progressively when a bad release can affect users. Alert on the user-impact signal that triggers rollback, not only deployment completion.
- Log version and correlation ID, export health/latency/error metrics, and provide a bounded shutdown period for in-flight work.
