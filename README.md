# GeneraPay

**GeneraPay** is a production-grade FinTech microservices platform demonstrating modern DevOps, cloud infrastructure automation, and CI/CD implementation on AWS.

This project covers the complete software delivery lifecycle — from containerized microservices to automated deployment, observability, and security on EKS.

---

## Technologies

| Category       | Technology                                |
|----------------|-------------------------------------------|
| Cloud          | AWS (EKS, RDS, MSK, ElastiCache, ECR, ALB, WAF, ACM, Route53, Secrets Manager) |
| IaC            | Terraform                                 |
| Containers     | Docker, multi-stage builds                |
| Orchestration  | Kubernetes (EKS)                          |
| Package Manager| Helm (umbrella + per-service charts)      |
| CI/CD          | GitHub Actions (planned), Jenkins (planned)|
| GitOps         | Argo CD (planned)                         |
| Web Server     | Nginx (frontend, admin-portal)            |
| Backend        | Node.js / Express 5                       |
| Frontend       | React 19 / Vite 7                         |
| Monitoring     | Prometheus, Grafana, CloudWatch, Loki     |
| Tracing        | OpenTelemetry, Tempo (planned)            |
| Security       | Kyverno, Trivy, Falco, External Secrets (planned) |
| Messaging      | Apache Kafka (KRaft mode), AWS MSK        |

---

## Project Structure

```text
generapay/
├── .agents/                 # AI agent engineering knowledge (skills)
├── charts/                  # Helm charts (generapay umbrella + 13 service charts)
├── ci-cd/                   # CI/CD pipeline scripts (GitHub Actions, Jenkins)
├── data/                    # Database schemas and init scripts
│   └── init/
│       └── 01-schemas.sql   # Consolidated PostgreSQL schema
├── docker/                  # Docker Compose stacks for local development
├── docs/                    # Architecture diagrams, runbooks, ADRs
├── infra/
│   ├── bootstrap/           # Terraform state backend (S3 + DynamoDB)
│   └── terraform/           # Main IaC — 20 AWS modules + 3 environments
├── kubernetes/              # Cluster-level K8s resources (HPAs, PDBs, NetworkPolicies)
├── messaging/               # Kafka topic definitions and schemas
├── platform/                # Platform layer (ArgoCD, monitoring, security)
│   └── monitoring/
│       └── prometheus/
│           └── prometheus.yml
├── scripts/                 # Operational helper scripts
├── services/                # Application services (12 total)
│   ├── gateway/             # API Gateway            (port 3000)
│   ├── auth-service/        # Authentication         (port 3001)
│   ├── user-service/        # User profiles & KYC    (port 3002)
│   ├── payment-service/     # Payments               (port 3003)
│   ├── transaction-service/ # Transactions           (port 3004)
│   ├── ledger-service/      # Double-entry ledger    (port 3005)
│   ├── notification-service/# Notifications          (port 3006)
│   ├── reporting-service/   # Analytics & reports    (port 3007)
│   ├── fraud-detection/     # Fraud risk engine      (port 3008)
│   ├── audit-service/       # Immutable audit log    (port 3009)
│   ├── frontend/            # Customer portal        (port 80)
│   └── admin-portal/        # Admin dashboard        (port 80)
├── shared/                  # Shared libraries (planned)
├── testing/                 # Test suites (planned)
└── tools/                   # Developer tooling (planned)
```

---

## Architecture

```
                    Internet
                        │
            Application Load Balancer (ALB)
                  │           │
            CloudFront    WAF (WAFv2)
                        │
              ┌─────────┴──────────┐
              │                    │
          Frontend           Admin Portal
         (React SPA)         (React SPA)
              │
           Gateway (port 3000)
              │
    ┌─────────┼─────────────────────────┐
    │         │         │               │
 Auth      Payment  Transaction      Ledger
(3001)     (3003)    (3004)          (3005)
    │         │
 User      Fraud        Notification   Audit
(3002)   Detection     (3006)         (3009)
          (3008)
    │         │
    └─────────┴───────────────────────┐
                                      │
                              PostgreSQL (RDS)
                              Redis (ElastiCache)
                              Kafka (MSK)
```

---

## Prerequisites

- Git, Docker, Docker Compose
- Terraform >= 1.6
- AWS CLI (configured)
- kubectl, Helm >= 3
- Make

---

## Quick Start (Local Development)

```bash
# Clone
git clone https://github.com/elvdevops/generapay.git
cd generapay

# Copy and configure environment
cp docker/.env.example docker/.env
# Edit docker/.env with your local values

# Start core services (all 12 microservices + postgres + redis)
cd docker && docker compose up -d

# Start Kafka (optional)
docker compose -f docker-compose.kafka.yml up -d

# Start monitoring (optional — prometheus + grafana)
docker compose -f docker-compose.monitoring.yml up -d

# Check service health
curl http://localhost:3000/health
```

---

## Available Make Commands

| Command             | Description                        |
|---------------------|------------------------------------|
| `make init`         | Initialize Terraform               |
| `make fmt`          | Format Terraform                   |
| `make validate`     | Validate Terraform                 |
| `make plan`         | Generate Terraform plan            |
| `make apply`        | Apply Infrastructure               |
| `make destroy`      | Destroy Infrastructure             |
| `make docker-build` | Build Docker Images                |
| `make docker-up`    | Start local containers             |
| `make docker-down`  | Stop local containers              |
| `make lint`         | Run pre-commit linters             |
| `make clean`        | Remove temporary files             |

---

## Infrastructure Modules

20 Terraform modules in `infra/terraform/modules/`:

`vpc` · `security-groups` · `iam` · `irsa` · `ecr` · `eks` · `addons` · `alb` · `acm` · `route53` · `waf` · `rds` · `dynamodb` · `redis` · `msk` · `cloudwatch` · `secrets-manager` · `backup` · `monitoring` · `bastion`

---

## CI/CD Pipeline (Planned)

```
Developer → GitHub → GitHub Actions → Terraform Plan → Terraform Apply
                                   → Docker Build → Trivy Scan → ECR Push
                                   → Helm Update → Argo CD Sync → Smoke Test
```

---

## Service Ports

| Service              | Port |
|----------------------|------|
| gateway              | 3000 |
| auth-service         | 3001 |
| user-service         | 3002 |
| payment-service      | 3003 |
| transaction-service  | 3004 |
| ledger-service       | 3005 |
| notification-service | 3006 |
| reporting-service    | 3007 |
| fraud-detection      | 3008 |
| audit-service        | 3009 |
| frontend             | 80   |
| admin-portal         | 80   |

---

## License

Licensed under the MIT License.
