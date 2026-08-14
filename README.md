# CloudPay Pro

CloudPay Pro is a production-grade FinTech microservices platform designed to demonstrate modern DevOps practices, cloud infrastructure automation, and CI/CD implementation on AWS.

This project serves as a hands-on portfolio project covering the complete software delivery lifecycle—from source code management to automated deployment and monitoring.

---

## Project Goals

- Infrastructure as Code (Terraform)
- Containerization (Docker)
- Container Orchestration (Kubernetes/ECS)
- CI/CD Automation (GitHub Actions & Jenkins)
- AWS Cloud Deployment
- Monitoring & Logging
- Secure Infrastructure
- High Availability
- Scalable Microservices Architecture

---

## Technologies

| Category | Technology |
|----------|------------|
| Cloud | AWS |
| IaC | Terraform |
| Containers | Docker |
| Orchestration | Kubernetes / Amazon ECS |
| Package Manager | Helm |
| CI/CD | GitHub Actions, Jenkins |
| Web Server | Nginx |
| Language | Node.js |
| Version Control | Git |
| Monitoring | Prometheus, Grafana, CloudWatch |
| Logging | Loki, Fluent Bit |

---

## Project Structure

```text
cloudpay-pro/
│
├── app/
├── infrastructure/
│   ├── terraform/
│   └── helm/
├── kubernetes/
├── docker/
├── scripts/
├── docs/
├── .github/
└── README.md
```

---

## Architecture

```
                    Internet
                        │
                Application Load Balancer
                        │
        ┌───────────────┼────────────────┐
        │               │                │
    Frontend        Auth Service    Payment Service
        │               │                │
        └───────────────┼────────────────┘
                        │
                    PostgreSQL
                        │
                    Amazon RDS
```

---

## Prerequisites

- Git
- Docker
- Docker Compose
- Terraform
- AWS CLI
- kubectl
- Helm
- Make

---

## Getting Started

Clone the repository

```bash
git clone https://github.com/elvdevops/cloudpay-pro.git

cd cloudpay-pro
```

Initialize Terraform

```bash
make init
```

Build containers

```bash
make docker-build
```

Run locally

```bash
make docker-up
```

---

## Available Make Commands

| Command | Description |
|----------|-------------|
| make init | Initialize Terraform |
| make fmt | Format Terraform |
| make validate | Validate Terraform |
| make plan | Generate Terraform plan |
| make apply | Apply Infrastructure |
| make destroy | Destroy Infrastructure |
| make docker-build | Build Docker Images |
| make docker-up | Start Containers |
| make docker-down | Stop Containers |
| make lint | Run Linters |
| make clean | Remove Temporary Files |

---

## CI/CD Pipeline

```
Developer
    │
    ▼
GitHub
    │
    ▼
GitHub Actions
    │
    ▼
Terraform Plan
    │
    ▼
Terraform Apply
    │
    ▼
Docker Build
    │
    ▼
Amazon ECR
    │
    ▼
Amazon ECS / Kubernetes
    │
    ▼
Production
```

---

## Future Enhancements

- Multi-region deployment
- Blue/Green Deployment
- Canary Releases
- ArgoCD
- Service Mesh (Istio)
- Vault Integration
- Auto Scaling
- Disaster Recovery

---

## License

Licensed under the MIT License.
