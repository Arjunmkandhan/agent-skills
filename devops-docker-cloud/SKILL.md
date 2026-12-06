---
name: devops-docker-cloud
description: Build containerized services and delivery workflows with reproducible builds, safe configuration, and production-ready operations.
---

# Containers and Cloud Delivery

- **Activate when:** Building or deploying containers, configuring cloud infrastructure, or changing delivery and runtime configuration.
- **Boundary / Pair with:** Use ops-observability-incidents for runtime telemetry and incident response; use devops-dependency-upgrades for package and toolchain changes.


Optimize for repeatable delivery and recovery, not only a successful local build.

## Build and runtime

- Use a minimal, pinned base image appropriate to the runtime; separate build dependencies from the final image when it meaningfully reduces attack surface or size.
- Make builds reproducible with lockfiles and explicit build inputs. Do not bake secrets, environment-specific configuration, or credentials into images or build logs.
- Run as a non-root user where compatible, expose only required ports, and handle signals for graceful shutdown.
- Configure readiness separately from liveness when dependencies or warm-up make that distinction meaningful. Set CPU, memory, timeout, and concurrency behavior based on measured workload.

## Delivery

- Treat infrastructure and deployment configuration as reviewable code. Separate immutable artifact promotion from environment configuration.
- Prefer progressive rollout and observable rollback for customer-facing workloads. Document the health signal that decides promotion or rollback.
- Supply chain controls should include source provenance, dependency/image scanning, and least-privilege runtime identity in proportion to the deployment's risk.

Read [references/release-operability.md](references/release-operability.md) for deployment gates and incident-ready configuration.

## Verification

- Build from a clean context, run the image as its configured user, and exercise health checks plus graceful termination.
- Validate that a missing secret, unavailable dependency, and a failed rollout produce safe, diagnosable behavior.

## Output contract

Return a Deployment Readiness Pack containing build/runtime configuration, secret and permission boundaries, health/readiness behavior, rollout/rollback steps, and clean-build/runtime verification.
