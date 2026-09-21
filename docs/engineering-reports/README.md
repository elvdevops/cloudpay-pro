# Engineering Reports

This folder contains all engineering reports produced during the GeneraPay
platform build. Each document is named after the work it describes.

| File | What it covers |
|---|---|
| [repository-audit-and-gap-analysis.md](./repository-audit-and-gap-analysis.md) | Full repository audit, architecture review, and implementation-gap analysis produced before any changes were made |
| [phase0-critical-fixes-and-generapay-rename.md](./phase0-critical-fixes-and-generapay-rename.md) | Phase 0 critical bug fixes (port collisions, Terraform backend, Postgres init, Prometheus config, ECR repos) and full project rename from CloudPay Pro → GeneraPay |
| [phase2-7-security-helm-gateway-infra-app-observability.md](./phase2-7-security-helm-gateway-infra-app-observability.md) | Phases 2–7: security hardening, Helm/K8s correctness, gateway routing, infrastructure scaffolding, application completeness, and full observability stack |

> Security runbook is kept separately in [`../security/secret-remediation.md`](../security/secret-remediation.md)
> as it is an operational document rather than an engineering report.
