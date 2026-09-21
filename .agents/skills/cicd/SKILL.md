---
name: cicd
description: Maintain GeneraPay CI/CD, GitOps, image build/release, security scanning, deployment, rollback, and smoke-test workflows. Use for GitHub Actions, Jenkins, shared libraries, pipeline scripts, ECR publishing, Argo CD, and release automation.
---

# CI/CD and GitOps Skill

## Scope

Primary paths:
- `ci-cd/`
- `platform/gitops/argocd/`
- deployment-related `scripts/`

## Pipeline stages

Where applicable, preserve a logical flow:

1. source validation
2. dependency installation
3. unit/integration tests
4. static/security checks
5. container build
6. image scan
7. image push to ECR
8. manifest/Helm update
9. GitOps synchronization/deployment
10. smoke test
11. rollback on defined failure conditions

## Rules

- Never hard-code cloud credentials in pipelines.
- Prefer short-lived credentials and approved GitHub/AWS identity mechanisms.
- Keep secrets in the CI secret store or AWS Secrets Manager as appropriate.
- Pin third-party actions/images where the project's security policy requires it.
- Keep build and deployment scripts deterministic.
- Ensure image tags are traceable to a commit/release.
- Do not deploy an untested image merely because it built successfully.
- Keep production deployment controls separate from development convenience.

## GitOps

Argo CD is the GitOps control plane. Keep:

- applications
- projects
- repositories
- app-of-apps relationships

consistent with the actual Helm/Kubernetes structure.

Do not introduce direct `kubectl apply` deployment as the primary production mechanism if the GitOps design is intended to manage that resource.

## Rollbacks

A rollback should identify:

- application/chart/image version
- affected environment
- reason for rollback
- verification after rollback

Never claim a rollback succeeded without verification.
