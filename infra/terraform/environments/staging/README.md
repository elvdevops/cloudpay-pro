# CloudPay Pro - Staging Environment

This directory contains the Terraform configuration for the **staging** environment.

---

## Purpose

The staging environment is intended to closely mirror production and is used for:

- End-to-end testing
- User Acceptance Testing (UAT)
- Infrastructure validation
- Performance testing
- CI/CD pipeline validation
- Kubernetes upgrade testing
- Disaster recovery testing

---

## Prerequisites

Before deploying:

- Terraform >= 1.8
- AWS CLI configured
- Access to the AWS account
- Remote Terraform backend created
- Required IAM permissions

---

## Remote State

Terraform state is stored in:

Bucket:

cloudpay-pro-terraform-state

State Key:

staging/terraform.tfstate

Lock Table:

cloudpay-pro-terraform-locks

---

## Initialize

```bash
terraform init
```

---

## Validate

```bash
terraform validate
```

---

## Format

```bash
terraform fmt -recursive
```

---

## Plan

```bash
terraform plan -var-file="terraform.tfvars"
```

---

## Apply

```bash
terraform apply -var-file="terraform.tfvars"
```

---

## Destroy

```bash
terraform destroy -var-file="terraform.tfvars"
```

> Staging resources may contain representative test data. Verify before destroying the environment.

---

## Infrastructure

This environment deploys:

- VPC
- Security Groups
- IAM
- ECR
- EKS
- ALB
- ACM
- Route53
- WAF
- RDS
- DynamoDB
- Redis
- Amazon MSK
- CloudWatch
- Secrets Manager
- AWS Backup
- Monitoring Stack

---

## Notes

The staging environment should remain as close to production as possible. Differences should generally be limited to resource sizing, capacity, and cost-related settings.
