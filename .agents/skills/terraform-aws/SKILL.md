---
name: terraform-aws
description: Maintain GeneraPay AWS infrastructure and Terraform safely. Use for VPC, EKS, ECR, IAM/IRSA, ALB, ACM, Route53, WAF, RDS, DynamoDB, Redis, MSK, CloudWatch, Secrets Manager, backup, monitoring, environments, and Terraform state.
---

# Terraform AWS Skill

## Scope

Primary paths:
- `infra/bootstrap/`
- `infra/terraform/`
- `infra/terraform/modules/`
- `infra/terraform/environments/`
- `infra/terraform/scripts/`

## Existing infrastructure domains

Respect the existing modules for:
`vpc`, `eks`, `ecr`, `alb`, `acm`, `route53`, `waf`, `iam`, `security-groups`, `bastion`, `rds`, `dynamodb`, `redis`, `msk`, `cloudwatch`, `secrets-manager`, `backup`, and `monitoring`.

## Rules

- Reuse existing modules before creating new ones.
- Keep provider, Terraform, and module versions consistent with `versions.tf` and existing constraints.
- Preserve the S3 remote-state design and its locking mechanism unless explicitly changing state architecture.
- Treat `infra/bootstrap` as foundational state/backend infrastructure.
- Keep `dev`, `staging`, and `prod` isolated through their environment configuration.
- Prefer variables and locals over duplicated hard-coded values.
- Preserve standard project tags: `Project`, `Environment`, `ManagedBy`, `Owner`, and `Repository` when applicable.
- Never hard-code secrets in Terraform configuration.
- Use Secrets Manager for sensitive application secrets and reference them through approved integrations.
- Use IAM/IRSA for EKS workloads that require AWS permissions.
- When changing an IAM policy, verify least privilege and every AWS API/resource it is intended to access.

## EKS integration checks

When changing EKS infrastructure, cross-check:

- cluster version and add-ons
- node groups/node bootstrap approach
- VPC/subnets/security groups
- ECR access
- EBS CSI and storage
- AWS Load Balancer Controller
- ExternalDNS
- Cluster Autoscaler
- Secrets/external secrets integration
- metrics-server and autoscaling
- IRSA service accounts
- Kubernetes/Helm consumers

## Validation

Before proposing `apply`:

1. `terraform fmt -check` or `terraform fmt` as appropriate.
2. `terraform validate`.
3. Run the correct environment plan.
4. Inspect the plan for unintended replacement/destruction.
5. Check outputs consumed by Kubernetes/Helm or operational scripts.

Never claim an apply succeeded unless the command actually succeeded.
