# CloudPay Pro - Production Environment

This directory contains the Terraform configuration for the **production** environment.

---

## Purpose

The production environment hosts the live CloudPay Pro platform and is intended for real customer workloads.

It is designed to provide:

- High availability
- Fault tolerance
- Secure networking
- Centralized monitoring
- Automated backups
- Disaster recovery readiness
- Production-grade Kubernetes infrastructure

---

## Prerequisites

Before deploying:

- Terraform >= 1.8
- AWS CLI configured
- Access to the production AWS account
- Bootstrap infrastructure deployed
- S3 remote backend available
- DynamoDB state locking table created
- IAM permissions for production deployments

---

## Remote State

Terraform state is stored in:

**S3 Bucket**

cloudpay-pro-terraform-state

**State File**

prod/terraform.tfstate

**Lock Table**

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

## Create an Execution Plan

```bash
terraform plan -var-file="terraform.tfvars"
```

---

## Deploy

```bash
terraform apply -var-file="terraform.tfvars"
```

---

## Destroy

```bash
terraform destroy -var-file="terraform.tfvars"
```

> **Warning:** Production infrastructure should not be destroyed without an approved change process. Ensure deletion protection is disabled only when intentional.

---

## Production Infrastructure

This environment deploys:

- Amazon VPC
- Security Groups
- IAM
- Amazon ECR
- Amazon EKS
- Application Load Balancer
- AWS Certificate Manager
- Amazon Route 53
- AWS WAF
- Amazon RDS
- Amazon DynamoDB
- Amazon ElastiCache for Redis
- Amazon MSK
- Amazon CloudWatch
- AWS Secrets Manager
- AWS Backup
- Kubernetes Monitoring Stack

---

## Operational Guidelines

- Always review the execution plan before applying changes.
- Use pull requests and CI/CD pipelines for infrastructure updates.
- Enable state locking to prevent concurrent changes.
- Monitor infrastructure health through CloudWatch and Grafana.
- Regularly review backup and disaster recovery procedures.
- Rotate credentials and secrets according to your security policy.
