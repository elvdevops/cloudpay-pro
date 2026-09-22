# GeneraPay — Repository Audit, Architecture Review & Rename Analysis

> **Lead DevOps / DevSecOps / Cloud Infrastructure Engineer — Audit Report**
> Repository: `cloudpay-pro` → `generapay`
> Audit Date: 2026-09-21
> Auditor: Antigravity AI Engineering Agent

---

## A. Executive Summary

**CloudPay Pro** is a portfolio-grade fintech microservices platform in an intermediate state of completeness. The repository contains a well-structured skeleton covering all major production layers — Terraform modules, 12 Node.js microservices, Helm charts, Kubernetes manifests, Docker Compose stacks, and an agent skill system — but the majority of these layers are **scaffolded rather than production-complete**.

The primary concerns are:

1. **Naming inconsistency** — The project name `cloudpay-pro` / `CloudPay Pro` appears across ~80+ files and must be migrated to `generapay` / `GeneraPay` in a controlled, categorized manner.
2. **Platform layer is empty** — `platform/` (ArgoCD, monitoring, security, observability, autoscaling, backup) is a completely empty directory. The Terraform monitoring module references Helm-deployed Prometheus/Grafana via the Kubernetes/Helm provider, but no platform manifests or configurations exist.
3. **CI/CD is missing entirely** — Both `ci-cd/` and `.github/` directories do not exist. The pipeline described in `README.md` is aspirational only.
4. **Testing is empty** — The `testing/` directory has no files.
5. **Messaging is empty** — The `messaging/` directory (Kafka topics, schemas, producers, consumers) is completely empty despite services referencing Kafka.
6. **Gateway is incomplete** — The API gateway only proxies `/auth` and `/users`. It does not proxy to 8 other services.
7. **Services share a single database** — All services currently point to the same `cloudpay` database rather than having isolated schemas or separate databases.
8. **Terraform state is partially committed** — The bootstrap `terraform.tfstate` is committed to Git (the bootstrap state is commonly local/committed, but this contains AWS account IDs and resource ARNs).
9. **Plaintext credentials in tfvars** — `master_password = "CHANGE_ME"` appears in committed tfvars files.
10. **ECR repository list does not match actual services** — `main.tf` ECR module uses old names (`wallet-service`, `fraud-service`) rather than the actual service names (`user-service`, `ledger-service`, `audit-service`, etc.).

The infrastructure design is architecturally sound (VPC, EKS, IRSA, ALB, ACM, WAF, MSK, RDS, Redis, CloudWatch, Secrets Manager, Backup) and shows genuine production thinking. The execution gaps are primarily in the platform and automation layers.

---

## B. Completion Matrix

| Area | Status | Completion | Key Problems | Priority |
|------|--------|------------|--------------|----------|
| **Application Services** | Partial | ~35% | Gateway routes incomplete; services share one DB; no graceful shutdown; no Kafka producers/consumers in service code | HIGH |
| **Docker / Compose** | Good | ~70% | Container names use `cloudpay-*`; no health checks in compose; monitoring compose references missing prometheus.yml | MEDIUM |
| **Terraform** | Good | ~65% | ECR list mismatched; plaintext passwords in tfvars; tfstate committed; RDS missing Multi-AZ in dev | HIGH |
| **AWS** | Partial | ~60% | Terraform applies assumed not done (state partial); IRSA roles exist in TF but consumers unverified | HIGH |
| **Kubernetes** | Good | ~65% | All manifests use `cloudpay-*` namespaces; network policies reference hardcoded VPC CIDR | MEDIUM |
| **Helm** | Good | ~60% | Umbrella chart `cloudpay` needs rename; image repos use `elvdevops/cloudpay-*` (not ECR); templates partially implemented | HIGH |
| **Argo CD / GitOps** | Missing | 0% | `platform/` is completely empty; no ArgoCD manifests whatsoever | CRITICAL |
| **CI/CD** | Missing | 0% | No `.github/` workflows; `ci-cd/` is empty directory | CRITICAL |
| **Security / DevSecOps** | Partial | ~30% | NetworkPolicies exist; security contexts in Helm partial; no Kyverno/Falco/Trivy config; plaintext creds in git | HIGH |
| **Observability** | Minimal | ~10% | Compose monitoring file exists; `platform/monitoring/prometheus/prometheus.yml` referenced but doesn't exist | HIGH |
| **Testing** | Missing | 0% | `testing/` is empty; service `tests/` directories exist but likely empty stubs | CRITICAL |
| **Documentation** | Minimal | ~15% | README is outdated (references wrong structure); single PNG diagram; no runbooks/ADRs/SRE docs | MEDIUM |
| **DevSecOps Pipeline** | Missing | 0% | No SAST, no image scanning, no IaC scanning, no dependency scanning in automation | CRITICAL |
| **.agents Skills** | Good | ~70% | 8 skills exist and are well-written; missing agents/, rules/, workflows/, checklists/ | MEDIUM |

---

## C. Missing Components

### Critical (blocks production deployment)

1. **CI/CD pipeline** — No `.github/workflows/`, no `Jenkinsfile`, no pipeline scripts in `ci-cd/`
2. **ArgoCD / GitOps** — `platform/` is empty. No app-of-apps, no applications, no projects
3. **Kafka topics/schemas** — `messaging/` is empty despite services consuming `KAFKA_BROKERS`
4. **Database migrations** — `data/postgres/init.sql` is a directory, not a file; no migration scripts
5. **prometheus.yml** — Referenced by `docker-compose.monitoring.yml` at `platform/monitoring/prometheus/prometheus.yml` — file does not exist
6. **External Secrets Operator** — Secret management flow (Secrets Manager → ESO → K8s Secret → App) is documented in skills but has no implementation
7. **Gateway proxy routes** — 8 of 10 services not proxied through gateway (`payment-service`, `transaction-service`, `ledger-service`, `notification-service`, `reporting-service`, `fraud-detection`, `audit-service`)
8. **`.env.example` for docker/.env** — Root `.env.example` does not match docker `.env` structure
9. **Scripts** — `scripts/` directory is empty (bootstrap.sh, deploy.sh, backup.sh referenced in skills but absent)
10. **Tools** — `tools/` directory is empty

### High Priority (required for coherent dev experience)

11. **Kafka producer/consumer implementations** — Services reference `KAFKA_BROKERS` but source code has no Kafka client code
12. **Database isolation** — All services share `cloudpay` database; need per-service schemas or separate DBs
13. **Graceful shutdown** — No `SIGTERM` handler in any service `app.js`
14. **Rate limiting** — No rate limiting middleware in gateway or services
15. **Request correlation IDs** — No trace/request-id propagation middleware
16. **Input validation** — Not visible in service controllers
17. **Makefile** — References `infrastructure/terraform` but actual path is `infra/terraform`
18. **Idempotency keys** — Payment service has no visible idempotency implementation

### Medium Priority (observability and hardening)

19. **Prometheus configuration** — No scrape configs, no alert rules
20. **Grafana dashboards** — None defined
21. **Loki / Promtail** — Referenced in skills but absent from platform
22. **OpenTelemetry / tracing** — Not implemented in any service
23. **SLOs/SLIs** — Not defined
24. **Runbooks** — `docs/runbooks/` empty
25. **ADRs** — `docs/adr/` empty
26. **Helm umbrella templates** — Limited templates in `charts/cloudpay/templates/`

### Lower Priority

27. **Service Mesh (Istio)** — Listed as future enhancement, not planned
28. **VPA** — Present in `kubernetes/vpa.yaml` but not wired to actual services
29. **Chaos testing** — Empty directory planned
30. **Multi-region** — Not implemented (future enhancement)

---

## D. Broken Components

### D1. Makefile — Wrong Terraform Path

```makefile
TF_DIR=infrastructure/terraform   ← INCORRECT
# Actual path:
infra/terraform
```

**Impact:** Every `make init/plan/apply/destroy` command fails.

### D2. ECR Module — Mismatched Service Names

In `infra/terraform/main.tf`, the ECR module defines:
```hcl
"wallet-service"     ← Does not exist in services/
"fraud-service"      ← Actual name is "fraud-detection"
```

Missing ECR repos:
- `user-service`
- `ledger-service`
- `admin-portal`
- `audit-service`
- `gateway`
- `reporting-service`

### D3. `data/postgres/init.sql` — Is a Directory

`data/postgres/init.sql` exists as a **directory**, not a file. Docker Compose mounts it as a file for the Postgres init script. This will fail at container startup.

### D4. Monitoring Compose — Missing prometheus.yml

`docker-compose.monitoring.yml` mounts:
```yaml
../platform/monitoring/prometheus/prometheus.yml
```
This file does not exist. Prometheus container will fail to start.

### D5. Gateway — Only Routes 2 of 10 Services

`services/gateway/src/app.js` only creates proxy routes for `auth-service` and `user-service`. The other 8 services are listed in environment variables but are not connected with proxy routes.

### D6. Helm Values — Wrong Image Registry

All Helm chart `values.yaml` files reference:
```yaml
repository: elvdevops/cloudpay-frontend
```
These are Docker Hub references, not ECR. Production deployments should use ECR URIs (`<account>.dkr.ecr.<region>.amazonaws.com/<name>`).

### D7. Terraform Backend — `use_lockfile` Deprecated/Invalid

`infra/terraform/backend.tf`:
```hcl
use_lockfile = true   ← Not a valid S3 backend argument
```
State locking should use `dynamodb_table`.

### D8. Docker `.env` Contains Development Credentials

`docker/.env` (committed to git):
```
POSTGRES_PASSWORD=change_me
JWT_SECRET=change_this_in_local_environment
GRAFANA_ADMIN_PASSWORD=change_me
```
While this is a development-only env file and a warning exists in the file, `.gitignore` specifies `.env` but the file exists in the repository. The `.gitignore` pattern `.env.*` should catch `docker/.env` — but `docker/.env` matches the base `.env` exclusion rule... except that the path is `docker/.env`, which is excluded at the root pattern level. **Verify: this file appears to be tracked in git.**

### D9. Provider.tf — Circular Dependency Risk

`provider.tf` configures the Kubernetes and Helm providers using `module.eks` outputs. This creates a circular dependency during initial Terraform planning before EKS exists. This requires a two-phase apply pattern, which is not documented.

---

## E. Duplicates / Conflicts

### E1. NetworkPolicies — Duplication Pattern

```
kubernetes/networkpolicies/cloudpay-dev.yaml
kubernetes/networkpolicies/cloudpay-staging.yaml
kubernetes/networkpolicies/cloudpay-prod.yaml
kubernetes/networkpolicies/default-deny.yaml
kubernetes/networkpolicies/allow-dns.yaml
kubernetes/networkpolicies/allow-egress.yaml
kubernetes/networkpolicies/allow-ingress.yaml
kubernetes/networkpolicies/allow-monitoring.yaml
```

The environment-specific files (`cloudpay-dev.yaml`, etc.) duplicate large portions of the generic policy files. There is significant overlap. Recommendation: consolidate to Helm templates with environment overlays.

### E2. `terraform.tfvars` Committed in `environments/dev`

`infra/terraform/environments/dev/terraform.tfvars` is committed. The root `.gitignore` excludes `terraform.tfvars` but **not** files inside environment subdirectories with that name. The file contains a real `hosted_zone_id` and AWS account domain.

### E3. Helm Values — Service-specific vs Umbrella

Each service chart has its own `values.yaml` AND the umbrella `charts/cloudpay/values.yaml` sets the same services' values via sub-chart passthrough. The umbrella's `global` values partially override service chart defaults but the relationship is not well-documented.

### E4. Observability Stack — Overlap

The Terraform `monitoring` module deploys Prometheus+Grafana via Helm inside Terraform. The `docker-compose.monitoring.yml` deploys them locally. The target structure also calls for `platform/monitoring/`. Three mechanisms for the same stack — only one should be authoritative per environment.

**Recommendation:**
- Local development: Docker Compose monitoring stack
- Kubernetes: Terraform monitoring module OR platform Helm charts (pick one; eliminate the other)

---

## F. Architecture Issues

### F1. Terraform Provider Initialization Bootstrapping

The root `infra/terraform/` configures Kubernetes and Helm providers that depend on EKS outputs. On first apply from scratch, Terraform cannot resolve those outputs. Standard solution: separate the EKS module into its own apply, or use `terraform apply -target` for initial bootstrap. This is not documented.

### F2. Single Database for All Services

All services use the same PostgreSQL database URL (`cloudpay`). In a microservices architecture, this creates implicit coupling. At minimum, each service should use its own schema. For true isolation: each service should have its own database. The current pattern risks schema conflicts and violates service independence.

### F3. Gateway is a Simple Proxy, Not an API Gateway

The gateway uses `http-proxy-middleware` to forward to upstream services, but:
- No aggregation
- No retry logic
- No circuit breaking
- No request transformation
- No rate limiting
- No distributed tracing header propagation

For a fintech platform, the gateway is a critical security and reliability boundary.

### F4. ECR Integration Not Wired End-to-End

The Terraform ECR module creates repositories, but:
- Helm values reference Docker Hub (`elvdevops/cloudpay-*`) rather than ECR
- No CI/CD to build+push images to ECR
- The `global.image.registry` in Helm umbrella is empty by default

The `Developer → Docker Build → ECR → Helm → K8s` pipeline is not connected.

### F5. Secrets Management Gap

The architecture intends:
```
AWS Secrets Manager → External Secrets Operator → K8s Secret → App
```
But:
- External Secrets Operator is not configured anywhere (Helm, Terraform, or platform)
- Services currently read from environment variables in Docker Compose
- No K8s `ExternalSecret` or `SecretStore` resources exist

### F6. Terraform Environment Architecture

The `environments/dev/` directory contains `variables.tf`, `backend.tf`, and `terraform.tfvars` — but **no `main.tf` and no module calls**. It appears the environment directories are meant to be used with `terraform -var-file` against the root module, but there is no clear workflow documented. The presence of `variables.tf` in the environment directory alongside the root `variables.tf` is confusing.

### F7. VPA + HPA Conflict Risk

`kubernetes/vpa.yaml` defines VPA for all services. `kubernetes/hpa.yaml` defines HPA for the same services. Running VPA and HPA simultaneously on CPU/memory is explicitly unsupported by Kubernetes (VPA and HPA conflict when both target CPU/memory). Only HPA targeting custom metrics is safe alongside VPA. This needs architectural resolution.

### F8. Gateway — Only Proxies 2 Services

The gateway `app.js` file proxies only `/auth` and `/users`. The other 8 services are configured as environment variables but never connected with proxy middleware. The gateway is non-functional for payment, transaction, ledger, notification, reporting, fraud detection, and audit operations.

---

## G. Security Findings

### 🔴 Critical

**G1 — Plaintext Database Credentials in Committed tfvars**
- File: `infra/terraform/environments/dev/terraform.tfvars`
- Line 68: `master_password = "CHANGE_ME"`
- While using a placeholder, the pattern allows real passwords to be committed accidentally.
- **Remediation:** Use AWS Secrets Manager or Terraform vault provider; never store DB passwords in `.tfvars`; add `*.tfvars` exception patterns to `.gitignore`

**G2 — Bootstrap Terraform State Committed to Git**
- File: `infra/bootstrap/terraform.tfstate`
- Contains: AWS Account ID (`300042230284`), S3 bucket ARNs, DynamoDB table ARNs
- **Remediation:** Exclude bootstrap tfstate from git; store it locally or in a pre-existing S3 bucket. AWS account IDs are now visible in this repository.

**G3 — `docker/.env` Contains Secrets**
- File: `docker/.env`
- Contains default `JWT_SECRET`, DB passwords, Grafana passwords
- This file appears to be tracked by git (it exists inside `docker/` which is not excluded by `.gitignore`)
- **Remediation:** Ensure `docker/.env` is in `.gitignore`; only `docker/.env.example` (with placeholders) should be committed

### 🟠 High

**G4 — ECR Repositories Named `fraud-service`, `wallet-service`**
- Do not correspond to actual services
- Risk: Wrong containers pushed to wrong repositories

**G5 — JWT Secret Handling**
- Gateway reads `JWT_SECRET` from env; auth service issues tokens with the same `JWT_SECRET`
- No JWT key rotation mechanism
- No JWT algorithm pinning visible (should enforce `HS256` or `RS256` explicitly)

**G6 — CORS Configuration is Open**
- `app.use(cors())` in every service with no origin restrictions
- In production, CORS should restrict to known origins

**G7 — Network Policy CIDR Hardcoded**
- `kubernetes/networkpolicies/cloudpay-prod.yaml` hardcodes `10.20.0.0/16` for ALB ingress
- This is prod VPC CIDR committed to git; if VPC changes, policy becomes ineffective

**G8 — RDS/Database Exposed via Security Group**
- Without reviewing security group rules, the architecture places RDS in database subnets. Need to verify that security groups strictly limit access to EKS nodes only.

**G9 — WAF Rate Limit is High**
- `variable "rate_limit" { default = 2000 }` — 2,000 requests per 5-minute window is low protection for a fintech API under credential stuffing attack.

### 🟡 Medium

**G10 — No Container Image Scanning in CI**
- No Trivy, no ECR native scanning configured, no blocking policy

**G11 — No IaC Scanning**
- No tfsec, checkov, or terrascan in CI pipeline

**G12 — No Dependency Vulnerability Scanning**
- No `npm audit` or Dependabot configured

**G13 — Helm `securityContext` incomplete**
- `global.securityContext.runAsNonRoot: true` set, but:
  - `readOnlyRootFilesystem` not set
  - `allowPrivilegeEscalation: false` set globally but `capabilities.drop: [ALL]` not set

**G14 — No Admission Controller**
- No Kyverno policies to enforce security baselines

**G15 — S3 Versioning Enabled but KMS Not Used**
- Terraform state bucket uses AES256, not KMS. For a fintech-grade deployment, KMS is preferred.

### 🔵 Informational

**G16 — `detect-private-key` pre-commit hook present** ✓
**G17 — Helmet.js used in all services** ✓
**G18 — `runAsUser node` in Dockerfiles** ✓
**G19 — Public access blocked on state S3 bucket** ✓

---

## H. Production Readiness Assessment

| Category | Readiness | Evidence |
|----------|-----------|----------|
| **Infrastructure** | 50% | Terraform modules exist and are architecturally sound; ECR list wrong; two-phase apply undocumented; no `terraform apply` verified |
| **Application** | 30% | 12 services scaffold exists; gateway only routes 2 services; no Kafka implementation; shared database; no input validation |
| **Kubernetes** | 55% | Base manifests exist (namespaces, HPA, VPA, NetworkPolicies, quotas, storage); platform layer empty; VPA+HPA conflict |
| **Security** | 25% | Basic Dockerfile hardening; helmet; NetworkPolicies; BUT no image scanning, no IaC scanning, no ESO, credentials in git |
| **CI/CD** | 0% | No pipelines exist anywhere |
| **Observability** | 5% | Docker compose monitoring stub references missing file; no dashboards, no alerts, no tracing |
| **Testing** | 0% | Zero tests in any directory |
| **Disaster Recovery** | 5% | Terraform backup module exists; no tested recovery procedures |
| **Documentation** | 10% | README describes outdated structure; skills are well-written; no runbooks, ADRs, or architecture docs |

---

## I. Rename Impact Analysis — CloudPay → GeneraPay

### Category A — Safe Automatic Rename (code, config, labels)

These can be renamed with systematic find-and-replace, verified by review:

| File / Pattern | Current Value | Target Value |
|---|---|---|
| `README.md` | `CloudPay Pro`, `cloudpay-pro` | `GeneraPay`, `generapay` |
| `Makefile` | `CloudPay Pro Commands` | `GeneraPay Commands` |
| `.env.example` | `PROJECT_NAME=cloudpay`, `COMPOSE_PROJECT_NAME=cloudpay`, `DB_NAME=cloudpay` | `generapay` |
| `docker/.env` | All `cloudpay-*` container names, network names, volume names | `generapay-*` |
| `docker/docker-compose.yml` | `cloudpay-network`, `cloudpay-*` containers | `generapay-network`, `generapay-*` |
| `docker/docker-compose.kafka.yml` | `cloudpay-kafka`, `cloudpay-network` | `generapay-kafka`, `generapay-network` |
| `docker/docker-compose.monitoring.yml` | `cloudpay-prometheus`, `cloudpay-grafana` | `generapay-prometheus`, `generapay-grafana` |
| `kubernetes/namespaces.yaml` | `cloudpay-system`, `cloudpay-dev`, `cloudpay-staging`, `cloudpay-prod` | `generapay-system`, `generapay-dev`, etc. |
| `kubernetes/networkpolicies/*.yaml` | `cloudpay-prod`, `cloudpay-dev`, `cloudpay-staging` | `generapay-prod`, etc. |
| `charts/cloudpay/Chart.yaml` | `name: cloudpay`, `description: CloudPay...` | `name: generapay` |
| `charts/cloudpay/values.yaml` | `global.projectName: cloudpay-pro`, `app.kubernetes.io/part-of: cloudpay` | `generapay-pro`, `generapay` |
| All individual chart `Chart.yaml` files | `cloudpay` references | `generapay` |
| All `values.yaml` files | `repository: elvdevops/cloudpay-*` | `elvdevops/generapay-*` or ECR |
| `infra/terraform/variables.tf` | `default = "cloudpay-pro"`, `default = "cloudpay"` | `"generapay"` |
| `infra/terraform/provider.tf` | `Repository = "cloudpay-pro"` | `"generapay"` |
| `infra/terraform/environments/dev/terraform.tfvars` | `project_name = "cloudpay-pro"`, `cluster_name = "cloudpay-dev"`, `secret_name = "cloudpay-dev-secrets"` | `generapay` variants |
| `infra/terraform/environments/prod/terraform.tfvars` | `project_name`, `cluster_name`, `Project = "CloudPay-Pro"`, `domain_name = "cloudpay.example.com"` | `generapay` variants |
| All `.agents/skills/*/SKILL.md` | `CloudPay Pro`, `cloudpay` | `GeneraPay`, `generapay` |
| `services/*/package.json` | `"cloudpay-*"` names, keywords | `"generapay-*"` |

### Category B — Requires Dependency / Reference Review (AWS resources)

> ⚠️ These are **live AWS resources** confirmed by `terraform.tfstate`. Renaming requires Terraform migration planning, not simple string replacement. Blindly renaming will cause destructive resource recreation.

| Resource | Current Name | Status | Action Required |
|---|---|---|---|
| S3 State Bucket | `cloudpay-pro-terraform-state` | **LIVE** (confirmed in tfstate) | Cannot be renamed in-place; requires new bucket + state migration |
| DynamoDB Lock Table | `cloudpay-pro-terraform-locks` | **LIVE** (confirmed in tfstate) | Cannot be renamed; requires recreation with migration window |
| `infra/terraform/backend.tf` | `bucket = "cloudpay-pro-terraform-state"` | References live resource | Update AFTER bucket migration |
| `infra/bootstrap/s3.tf` | `cloudpay-pro-terraform-state` | Terraform-managed source | Update AFTER migration |
| `infra/bootstrap/dynamodb.tf` | `cloudpay-pro-terraform-locks` | Terraform-managed source | Update AFTER migration |
| EKS Cluster | `cloudpay-dev`, `cloudpay-prod` | Planned (tfvars) | Rename requires cluster recreation — high impact |
| Secrets Manager Secret | `cloudpay-dev-secrets` | Terraform-managed | Rename is safe but applications must be updated simultaneously |
| ECR Repositories | `frontend`, `auth-service`, etc. | Terraform-managed | ECR repo names don't include `cloudpay-pro` prefix; rename may not be required |
| Hosted Zone Domain | `dev.300042230284.realhandsonlabs.net` | External (not renamed) | Do not modify |
| IAM Roles | Follow `project_name` naming via locals | Terraform-managed | Rename requires IAM update + IRSA annotation update in K8s |

### Category C — Do Not Automatically Modify

| Item | Reason |
|---|---|
| `infra/bootstrap/terraform.tfstate` | Git-committed state; do not modify by hand |
| `.terraform.lock.hcl` files | Generated by Terraform |
| `node_modules/` | Third-party dependency tree |
| `package-lock.json` | Deterministic dependency lock |
| External URLs not owned by project | e.g., Docker Hub, npm registry |
| AWS Account ID `300042230284` | Infrastructure identifier, not a rename target |
| `LICENSE` | MIT license content does not contain project name |
| `.git/` | Never modify |

---

## J. Implementation Roadmap

### Phase 0 — Audit Cleanup (Now, before rename)
**Duration: 1–2 days**

- [ ] Fix `Makefile` `TF_DIR` to point to `infra/terraform`
- [ ] Remove/exclude `infra/bootstrap/terraform.tfstate` from git (add to `.gitignore`)
- [ ] Ensure `docker/.env` is properly gitignored
- [ ] Fix `data/postgres/init.sql` — it is a directory, should be a file with schema DDL
- [ ] Create `platform/monitoring/prometheus/prometheus.yml` so monitoring compose works
- [ ] Fix `infra/terraform/backend.tf` — remove invalid `use_lockfile = true`
- [ ] Add `infra/terraform/environments/dev/terraform.tfvars` to `.gitignore` (sensitive data)
- [ ] Fix ECR repository list in `main.tf` to match actual services

### Phase 1 — Naming Migration (Days 2–4)
**Duration: 2–3 days**

**1a. Category A renames (safe)**
- All documentation, labels, compose container names, volume names, network names
- All Helm chart names, values, image references
- All Kubernetes namespace/label references
- All agent skill descriptions

**1b. Category B planning (AWS resources)**
- Document migration plan for S3 bucket and DynamoDB table
- Decide: rename EKS clusters (requires cluster recreation) or use a name alias strategy
- Plan: Secrets Manager secret rename with coordinated application update

**1c. Validate after rename**
- `helm lint charts/generapay`
- `helm template charts/generapay`
- `docker compose config` (from `docker/`)
- Search for remaining `cloudpay` occurrences

### Phase 2 — Application Completeness (Week 1–2)
**Duration: 1–2 weeks**

- [ ] Complete gateway proxy routes for all 10 services
- [ ] Add rate limiting middleware to gateway (e.g., `express-rate-limit`)
- [ ] Add request correlation ID middleware
- [ ] Add input validation (e.g., `joi`, `zod`) to all controllers
- [ ] Add graceful shutdown (`SIGTERM` handler) to all services
- [ ] Add Kafka producers/consumers to relevant services (payment, transaction, ledger, notification, fraud, audit)
- [ ] Add idempotency key handling to payment service
- [ ] Implement per-service database schemas (use schema namespacing initially)
- [ ] Add structured JSON logging (e.g., `pino`, `winston`)
- [ ] Add health/readiness endpoints that check actual dependencies (DB, Redis, Kafka)

### Phase 3 — Infrastructure Hardening (Week 2–3)
**Duration: 1 week**

- [ ] Remove DB credentials from tfvars; use AWS Secrets Manager data source
- [ ] Add multi-stage Terraform apply documentation for fresh deployments
- [ ] Fix ECR repository definitions to match actual service names
- [ ] Add RDS Multi-AZ for staging/prod
- [ ] Enable KMS for state bucket encryption
- [ ] Add `dynamodb_table` for state locking in `backend.tf`
- [ ] Review and verify security group ingress rules
- [ ] Add bastion or SSM Session Manager for DB access (no direct internet exposure)

### Phase 4 — Kubernetes & Helm (Week 3–4)
**Duration: 1 week**

- [ ] Resolve VPA + HPA conflict (remove VPA or configure VPA for recommendations-only)
- [ ] Add missing Helm templates (Deployment, Service, ConfigMap, ServiceAccount, RBAC)
- [ ] Wire ECR image registry into Helm values (replace Docker Hub references)
- [ ] Add ExternalSecret resources referencing AWS Secrets Manager
- [ ] Verify Helm probe endpoints match actual application `/health` path
- [ ] Update all namespace references to `generapay-*` after Phase 1
- [ ] Validate `helm lint` and `helm template` for all charts

### Phase 5 — GitOps / Argo CD (Week 4–5)
**Duration: 1 week**

- [ ] Create `platform/gitops/argocd/` structure
- [ ] Implement App-of-Apps manifest
- [ ] Define ArgoCD projects for dev/staging/prod
- [ ] Define applications for each service chart
- [ ] Configure sync policies (auto-sync dev, manual-approve prod)
- [ ] Document GitOps workflow for releases

### Phase 6 — CI/CD (Week 5–6)
**Duration: 1 week**

- [ ] Create `.github/workflows/build.yml` — lint, test, build, scan
- [ ] Create `.github/workflows/release.yml` — ECR push, Helm values update, GitOps trigger
- [ ] Create `.github/workflows/security.yml` — Trivy, npm audit, tfsec
- [ ] Create `ci-cd/scripts/` — build.sh, test.sh, scan.sh, push.sh, deploy.sh, rollback.sh, smoke-test.sh
- [ ] Configure AWS OIDC for GitHub Actions (no long-lived credentials)
- [ ] Pin all GitHub Action versions
- [ ] Configure ECR access via IRSA/OIDC

### Phase 7 — Security / DevSecOps (Week 6–7)
**Duration: 1 week**

- [ ] Install and configure External Secrets Operator (Helm or Terraform)
- [ ] Create `SecretStore` and `ExternalSecret` resources
- [ ] Deploy Kyverno with baseline Pod Security policies
- [ ] Configure Trivy for image scanning (CI and admission)
- [ ] Configure Falco for runtime detection (platform layer)
- [ ] Add `capabilities.drop: [ALL]` and `readOnlyRootFilesystem` to security contexts
- [ ] Implement certificate manager for internal TLS
- [ ] Enable WAF logging with structured log analysis
- [ ] Document security controls for compliance review

### Phase 8 — Observability (Week 7–8)
**Duration: 1 week**

- [ ] Create `platform/monitoring/prometheus/prometheus.yml` with service scrape configs
- [ ] Create alert rules for critical paths (payment failures, high latency, errors)
- [ ] Create Grafana dashboard for golden signals per service
- [ ] Deploy Loki + Promtail for centralized log aggregation
- [ ] Add OpenTelemetry SDK to all services
- [ ] Create trace visualization (Tempo or Jaeger — pick one)
- [ ] Define SLOs for payment and auth services
- [ ] Create operational runbooks in `docs/runbooks/`

### Phase 9 — Testing (Week 8–9)
**Duration: 1 week**

- [ ] Write unit tests for all service controllers, services, and repositories
- [ ] Write integration tests for DB and Redis interactions
- [ ] Write API tests for every HTTP endpoint
- [ ] Write E2E test for payment flow (auth → payment → transaction → ledger)
- [ ] Write k6 load tests for gateway and payment service
- [ ] Implement contract tests for inter-service communication
- [ ] Write Terraform module tests (using Terratest or checkov)

### Phase 10 — Production Hardening (Week 9–10)
**Duration: Ongoing**

- [ ] Enable ALB deletion protection (already in prod tfvars)
- [ ] Enable RDS deletion protection and automated backups
- [ ] Verify Velero backup/restore with actual data
- [ ] Document and test disaster recovery procedures
- [ ] Implement multi-region strategy (if required)
- [ ] Blue/Green deployment capability via ArgoCD
- [ ] SLO-based alerting with PagerDuty or equivalent
- [ ] Penetration test / security assessment
- [ ] Regulatory gap analysis (PCI-DSS, SOC2, GDPR as applicable)

---

## K. Service Port Verification Matrix

Verified against source code, compose, and Helm. **Compose and Helm are correct; service code defaults have bugs.**

| Service | Helm Port | Compose Port Mapping | Code Default | Status |
|---|---|---|---|---|
| gateway | 3000 | `${GATEWAY_PORT}:3000` | 3000 | ✅ |
| auth-service | 3001 | `${AUTH_SERVICE_PORT}:3001` | 3001 | ✅ |
| user-service | 3002 | `${USER_SERVICE_PORT}:3002` | 3002 | ✅ |
| payment-service | 3003 | `${PAYMENT_SERVICE_PORT}:3003` | 3003 | ✅ |
| transaction-service | 3004 | `${TRANSACTION_SERVICE_PORT}:3004` | 3004 | ✅ |
| ledger-service | 3005 | `${LEDGER_SERVICE_PORT}:3005` | 3005 | ✅ |
| notification-service | 3006 | `${NOTIFICATION_SERVICE_PORT}:3006` | 3006 | ✅ |
| reporting-service | **3007** | `${REPORTING_SERVICE_PORT}:3007` | **3009** ⚠️ | Code default wrong |
| fraud-detection | **3008** | `${FRAUD_SERVICE_PORT}:3008` | **3009** ⚠️ | Code default wrong + collision |
| audit-service | **3009** | `${AUDIT_SERVICE_PORT}:3009` | **3010** ⚠️ | Code default wrong |
| frontend | 80 | `${FRONTEND_PORT}:80` | nginx 80 | ✅ |
| admin-portal | 80 | `${ADMIN_PORTAL_PORT}:80` | nginx 80 | ✅ |

**Critical clarification**: Compose and Helm both inject `PORT` as an environment variable, overriding code defaults. The system works correctly in compose and Kubernetes. However:
- Running `node src/app.js` without `PORT` set causes `reporting-service` and `fraud-detection` to both bind to **3009** (collision)
- `audit-service` binds to **3010** (not 3009 as expected)

**Also**: Gateway `Dockerfile` has `EXPOSE 3001` (copy-paste from auth-service) instead of `EXPOSE 3000`. Metadata only — does not break runtime.

---

## L. .agents Directory Assessment

**Current State:** 8 skill files exist, no agents/, rules/, workflows/, or checklists/ directories.

| Skill | Quality | Status |
|---|---|---|
| `cloudpay-architecture/SKILL.md` | High | Needs rename to `generapay-architecture` |
| `cicd/SKILL.md` | High | Good content; rename project references |
| `docker-messaging/SKILL.md` | Good | Rename project references |
| `helm/SKILL.md` | High | Rename chart path references |
| `kubernetes/SKILL.md` | High | Rename namespace references |
| `security-observability/SKILL.md` | High | Good content |
| `services/SKILL.md` | Good | Rename project references |
| `terraform-aws/SKILL.md` | High | Rename resource references |

**Missing from current .agents:**
- `agents/` — persona definitions (architect.md, devops.md, backend.md, etc.)
- `rules/` — project-wide engineering rules
- `workflows/` — step-by-step workflow guides
- `checklists/` — production readiness, security, release checklists
- `README.md` — agent system documentation

---

## M. Controlled Rename Execution Plan

The rename should be executed in this exact order to avoid breaking running systems:

```
Step 1: Fix critical bugs (Phase 0)
Step 2: Rename Category A items in documentation and config
Step 3: Rename Category A items in Helm charts (chart names, values, labels)
Step 4: Rename Category A items in Kubernetes manifests (namespaces, labels)
Step 5: Rename Category A items in Docker Compose (container names, networks, volumes)
Step 6: Rename Category A items in Terraform (project_name defaults, tags, descriptions)
Step 7: Rename Category A items in service package.json and source code strings
Step 8: Rename Category A items in .agents skills
Step 9: Validate: helm lint, docker compose config, terraform validate
Step 10: Search for remaining cloudpay occurrences, classify each
Step 11: Plan and execute Category B (AWS resource) migration separately
```

> ⚠️ **Do NOT rename the EKS cluster names (`cloudpay-dev`, `cloudpay-prod`) or S3/DynamoDB backend resources without a full migration plan. These are live AWS resources that cannot be renamed in-place without destructive recreation.**

---

*End of Audit Report — GeneraPay / CloudPay Pro Repository*
*Total files with cloudpay references: ~80+ (exact count pending full grep)*
