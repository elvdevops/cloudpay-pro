---
name: security-observability
description: Apply GeneraPay security, observability, reliability, and operational practices. Use for Kyverno, Trivy, Falco, cert-manager, External Secrets, network policies, pod security, Prometheus, Grafana, Alertmanager, Loki, Promtail, OpenTelemetry, Tempo, Jaeger, backups, SRE runbooks, and security testing.
---

# Security and Observability Skill

## Security scope

Primary paths:
- `platform/security/`
- `testing/security/`
- CI security workflows
- container/Kubernetes security configuration

Security components include:
- Kyverno
- Trivy
- Falco
- cert-manager
- External Secrets
- NetworkPolicies
- Pod Security

## Security rules

Use defense in depth:

1. AWS IAM least privilege.
2. IRSA for workload AWS access.
3. Kubernetes RBAC least privilege.
4. Network segmentation and NetworkPolicies.
5. Non-root containers and restricted capabilities.
6. Image/dependency scanning.
7. Admission policies.
8. Runtime detection.
9. TLS/certificate management.
10. Secret management without plaintext credentials in Git.

When reporting a vulnerability, distinguish confirmed findings from assumptions. Provide affected component, evidence, impact, and remediation without exaggeration.

## Observability scope

Primary paths:
- `platform/monitoring/`
- `platform/observability/`
- `docs/sre/`
- `docs/runbooks/`

Use the platform's intended stack for:
- Prometheus metrics
- Grafana dashboards
- Alertmanager alerts
- Loki/Promtail logs
- OpenTelemetry telemetry
- Tempo/Jaeger tracing
- kube-state-metrics

## Reliability rules

For production-critical services, consider:

- SLIs/SLOs where documented
- actionable alerts rather than noisy alerts
- readiness/liveness behavior
- resource saturation
- dependency health
- error rates and latency
- queue lag and DLQ volume
- database/Redis health
- backup/restore verification

## Backup and DR

Primary paths:
- `platform/backup/`
- `testing/disaster-recovery/`
- `docs/architecture/disaster-recovery.drawio`
- `scripts/backup.sh`
- `scripts/restore.sh`

Backups are not considered reliable merely because they exist. Recovery procedures should be testable and documented.

## Operational changes

When a change affects monitoring or operations:

- update dashboards/alerts if needed
- update runbooks when procedures change
- document new failure modes
- avoid exposing secrets in logs or dashboards
