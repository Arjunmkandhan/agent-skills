# Tool Contract Checklist

- One operation per tool; name it as a verb plus domain object.
- Define input types, required fields, bounds, defaults, and validation errors. Validate again in the provider adapter.
- Return stable, compact result fields such as `status`, `id`, `data`, and a safe `message`; do not return raw provider responses by default.
- Mark mutations clearly and make duplicate calls safe through idempotency keys or durable de-duplication.
- Categorize errors as invalid input, unauthenticated/unauthorized, not found/conflict, rate-limited, dependency failure, or internal failure. Include a request ID for support.
- Log correlation ID, tool, outcome, duration, and redacted error category; never log credentials or full sensitive payloads.
