---
name: ai-mcp-builder
description: Build or debug Model Context Protocol servers and tool integrations with stable contracts, least privilege, and observable failures.
---

# MCP Builder

Design an MCP server as a product boundary: its tools should be safe to discover, hard to misuse, and useful without hidden local knowledge.

## Tool and resource design

- Choose a tool for an action, a resource for addressable data, and a prompt only for reusable user-facing guidance. Do not expose implementation details merely because they are available.
- Keep tool names action-oriented and inputs typed, constrained, and documented. Return compact structured results with stable fields; place large artifacts behind references or resources.
- Validate inputs server-side, normalize errors into actionable categories, and avoid leaking credentials, filesystem paths, or internal stack traces.
- Request and retain only the permissions needed by each operation. Destructive or externally visible operations need an explicit confirmation boundary in the client workflow or tool contract.
- Keep transport, business logic, and provider adapters separate so tools can be tested without a live service.

## Reliability

- Set timeouts, define retryability per error, and use idempotency keys where a client retry could repeat a mutation.
- Version changes additively when clients may depend on existing schemas. Deprecate fields before removing them.
- Provide health diagnostics that are safe to expose and structured logs with correlation IDs.

Read [references/tool-contracts.md](references/tool-contracts.md) when adding a tool, resource, authentication boundary, or retry behavior.

## Verification

- Test discovery, valid and invalid requests, authorization denial, provider timeout, and a retry of every mutation.
- Run the server through the target client when possible; protocol conformance alone does not prove the UX is usable.
