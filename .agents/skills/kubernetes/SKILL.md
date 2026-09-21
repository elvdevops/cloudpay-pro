---
name: kubernetes
description: Build, review, troubleshoot, and secure GeneraPay Kubernetes resources on EKS. Use for namespaces, workloads, services, ingress, storage, PDBs, HPA/VPA, quotas, limits, network policies, service accounts, security contexts, and AWS-integrated Kubernetes resources.
---

# Kubernetes Skill

## Scope

Primary paths:
- `kubernetes/`
- `platform/`
- `charts/*/templates/`
- `platform/gitops/argocd/`

## Baseline

GeneraPay runs on EKS and separates cluster/platform concerns from application workloads. Keep cluster-wide resources in `kubernetes/` or `platform/` where appropriate, and keep application deployment logic in Helm charts.

## Workload rules

For application workloads, verify:

- Deployment/StatefulSet/Job kind is appropriate.
- Namespace is intentional.
- Labels and selectors match exactly.
- Container ports match the application and Service.
- Readiness and liveness/startup probes are meaningful.
- Requests and limits are defined appropriately.
- Security context follows least privilege.
- Containers do not run privileged unless explicitly required.
- `runAsNonRoot`, filesystem permissions, and capabilities are considered.
- Pod disruption behavior is defined for critical workloads.
- HPA/VPA behavior does not conflict with resource configuration.
- ConfigMaps and Secrets are separated correctly.
- AWS permissions use service accounts/IRSA rather than static credentials.

## Networking

Cross-check:

- Service ports and target ports.
- Ingress/ALB behavior.
- NetworkPolicies.
- DNS/service discovery.
- Security groups and AWS load balancer configuration.
- TLS/cert-manager integration where applicable.

## Storage

Verify StorageClass, PVC, access mode, EBS CSI integration, backup/snapshot requirements, and workload restart behavior before changing persistent storage.

## Security

Prefer Pod Security standards, Kyverno policies, network policies, non-root containers, read-only filesystems where compatible, minimal Linux capabilities, image scanning, and runtime monitoring.

## Troubleshooting workflow

When debugging:

1. Inspect namespace and resource status.
2. Check events.
3. Inspect pod/container logs.
4. Verify Service endpoints/selectors.
5. Verify probes.
6. Verify ConfigMaps/Secrets references without exposing secret values.
7. Verify service accounts and RBAC.
8. Check ingress/load balancer events.
9. Check resource requests/limits and scheduling.
10. Compare the live configuration with the Git/Helm source.

Do not fix a Kubernetes symptom by changing unrelated Terraform resources without establishing the dependency.
