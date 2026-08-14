# Development Environment

This directory contains the Terraform configuration for the **development** environment.

---

## Purpose

The development environment is used for:

- Infrastructure development
- Testing new Terraform modules
- CI/CD validation
- Kubernetes testing
- Integration testing

It mirrors the production architecture while using smaller, lower-cost AWS resources.

---

## Prerequisites

Before deploying, ensure that:

- AWS CLI is configured
- Terraform >= 1.8 is installed
- The Terraform bootstrap project has created:
  - S3 remote state bucket
  - DynamoDB state locking table
- Appropriate AWS IAM permissions are available

---

## Initialize Terraform

```bash
terraform init
```

---

## Validate Configuration

```bash
terraform validate
```

---

## Format Files

```bash
terraform fmt -recursive
```

---

## Create an Execution Plan

```bash
terraform plan -var-file="terraform.tfvars"
```

---

## Deploy Infrastructure

```bash
terraform apply -var-file="terraform.tfvars"
```

---

## Destroy Infrastructure

```bash
terraform destroy -var-file="terraform.tfvars"
```

> **Warning:** Destroying the environment permanently deletes all managed infrastructure unless deletion protection is enabled.

---

## Remote State

Terraform state is stored remotely in:

- **S3 Bucket:** `cloudpay-pro-terraform-state`
- **State Key:** `dev/terraform.tfstate`
- **Lock Table:** `cloudpay-pro-terraform-locks`

---

## Architecture

This environment deploys:

- VPC
- IAM
- Security Groups
- EKS
- ECR
- ALB
- ACM
- Route 53
- WAF
- RDS
- DynamoDB
- Redis
- MSK
- CloudWatch
- Secrets Manager
- AWS Backup
- Kubernetes Monitoring Stack

---

## Notes

This environment is intended for development and testing. Resource sizes are intentionally smaller than production to reduce AWS costs while maintaining architectural parity.
