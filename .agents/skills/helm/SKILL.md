---
name: helm
description: Develop and review GeneraPay Helm charts and the umbrella chart. Use for values, templates, Deployments, Services, ConfigMaps, Secrets integration, ingress, autoscaling, probes, security contexts, environment-specific configuration, and chart dependencies.
---

# Helm Skill

## Scope

Primary paths:
- `charts/generapay/`
- `charts/frontend/`
- `charts/admin-portal/`
- `charts/gateway/`
- `charts/auth-service/`
- `charts/user-service/`
- `charts/payment-service/`
- `charts/transaction-service/`
- `charts/ledger-service/`
- `charts/notification-service/`
- `charts/reporting-service/`
- `charts/fraud-detection/`
- `charts/audit-service/`
- `charts/platform/`

## Core rules

- Treat `charts/generapay` as the umbrella coordination layer.
- Keep service-specific defaults in the service chart and environment overrides in the appropriate values files.
- Avoid duplicating large manifests across environments.
- Use Helm helpers for repeated labels/names and keep naming predictable.
- Do not put real credentials in `values.yaml` or environment values files.
- Use the project's external secret/Secrets Manager approach for sensitive values.
- Keep image repository/tag configuration aligned with Terraform ECR repositories and CI/CD output.
- Keep Service ports aligned with the actual service containers.
- Keep probes aligned with real application health endpoints.
- Ensure ingress hosts, paths, TLS, and annotations match the chosen ingress controller.
- Preserve security contexts, resource requests/limits, PDBs, and autoscaling behavior.

## Cross-check before changing a chart

Inspect the corresponding service:

`services/<service>/`

Then check:

1. Dockerfile exposed/listening port.
2. Application startup command.
3. Environment variables.
4. Health endpoints.
5. Dependencies such as PostgreSQL, Redis, Kafka, or other services.
6. ECR image name.
7. Terraform-provisioned AWS resources.
8. Service account/IRSA requirements.
9. Kubernetes namespace and network policy.

## Validation

Use:

- `helm lint`
- `helm template`
- environment-specific values validation
- Kubernetes schema/manifest validation where available

When changing multiple charts, validate both the individual chart and the umbrella chart.

Never report a Helm deployment as successful unless it was actually deployed and verified.
