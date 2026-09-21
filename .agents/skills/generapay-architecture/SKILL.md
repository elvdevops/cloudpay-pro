---
name: generapay-architecture
description: Understand and maintain the GeneraPay production-style fintech platform as a whole. Use when a task crosses multiple layers such as AWS Terraform, EKS, Kubernetes, Helm, services, Kafka, databases, GitOps, CI/CD, security, observability, backups, or disaster recovery.
---

# GeneraPay Architecture Skill

## Purpose

Treat GeneraPay as one integrated system rather than a collection of unrelated files. Before making changes, identify the affected layers and preserve the existing architecture.

## Repository model

- `infra/` provisions AWS infrastructure with Terraform.
- `platform/` contains cluster/platform components such as Argo CD, ingress, monitoring, observability, security, autoscaling, backup, and Istio.
- `services/` contains the application services and web portals.
- `messaging/` contains Kafka topics, producers, consumers, DLQ configuration, and schemas.
- `data/` contains PostgreSQL, Redis, and Kafka data definitions/migrations.
- `charts/` contains the application Helm charts and the `generapay` umbrella chart.
- `kubernetes/` contains cluster-level/base Kubernetes resources.
- `ci-cd/` contains build, test, scan, release, deployment, rollback, and smoke-test automation.
- `testing/` contains unit, integration, contract, E2E, load, chaos, DR, benchmark, and security tests.
- `docker/` contains local development Compose stacks.
- `scripts/` contains operational helper scripts.
- `docs/` contains architecture diagrams, runbooks, ADRs, SRE material, APIs, and screenshots.
- `shared/` contains reusable libraries, configs, protobufs, and API contracts.

## Core architecture relationships

Keep these relationships consistent:

1. Terraform creates AWS resources and IAM dependencies.
2. ECR repositories correspond to deployable containerized services.
3. EKS provides the Kubernetes runtime.
4. IRSA/IAM roles are used by AWS-integrated workloads instead of static AWS credentials.
5. ALB/ingress resources expose approved application entry points.
6. RDS/PostgreSQL provides relational persistence where required.
7. Redis provides caching/session/short-lived data where appropriate.
8. MSK/Kafka provides asynchronous event communication.
9. Secrets Manager is the source of sensitive AWS-managed secrets; Kubernetes workloads should consume secrets through the project's approved external-secret mechanism.
10. Helm packages application deployments; the umbrella chart coordinates the application stack.
11. Argo CD/GitOps is the intended deployment control plane for Kubernetes environments.
12. Observability must cover metrics, logs, traces, alerts, and service health.
13. Security controls must be layered across AWS, Kubernetes, containers, dependencies, network policy, runtime, and CI/CD.

## Change workflow

Before modifying a cross-cutting component:

1. Inspect the existing implementation and related docs.
2. Identify upstream and downstream dependencies.
3. Check naming, namespaces, ports, labels, selectors, image names, secrets, service accounts, and environment variables.
4. Cross-check Terraform outputs and Kubernetes/Helm consumers.
5. Make the smallest coherent change.
6. Preserve existing files unless they are genuinely obsolete.
7. Validate syntax and configuration.
8. Update documentation when architecture or operational behavior changes.
9. Summarize every changed file and the dependency impact.

## Environment rules

Environments are `dev`, `staging`, and `prod`. Never assume production values are appropriate for development. Keep environment-specific configuration in the appropriate Terraform environment and Helm values file.

## Safety rules

- Never commit real credentials, tokens, private keys, or passwords.
- Do not invent AWS resource IDs, endpoints, secrets, certificates, DNS records, or IAM role ARNs.
- Do not delete infrastructure or application resources without explicit instruction.
- Do not silently replace the repository architecture with a simpler alternative.
- Prefer existing modules, charts, shared libraries, and conventions over introducing duplicates.
