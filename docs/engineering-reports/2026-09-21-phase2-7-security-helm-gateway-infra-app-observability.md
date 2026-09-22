# GeneraPay Phase 2–7 Walkthrough

> Continues from the Phase 0+1 walkthrough (audit, bug fixes, rename).
> All changes are non-destructive to live AWS resources.

---

## Phase 2 — Security Critical

### 2.1 IDOR Fix: Payment Status Update
**Files:** [`payment.controller.js`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/services/payment-service/src/controllers/payment.controller.js) · [`payment.service.js`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/services/payment-service/src/services/payment.service.js) · [`payment.repository.js`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/services/payment-service/src/repositories/payment.repository.js)

`PATCH /payments/:id/status` previously accepted any authenticated user's request for any payment ID. Fixed by threading `req.user.sub` through controller → service → repository. The SQL `UPDATE` now requires `WHERE id = $2 AND user_id = $3`. Returns `404` on no match (not `403`) to avoid leaking record existence.

### 2.2 IDOR Fix: Transaction Status Update
**Files:** [`transaction.controller.js`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/services/transaction-service/src/controllers/transaction.controller.js) · [`transaction.service.js`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/services/transaction-service/src/services/transaction.service.js) · [`transaction.repository.js`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/services/transaction-service/src/repositories/transaction.repository.js)

Same ownership fix as payment. `PATCH /transactions/:id/status` now enforces `user_id` ownership.

### 2.3 SSL `rejectUnauthorized` Fix (9 services)
**Files:** `services/*/src/config/database.js` (all 9 backend services)

All services previously hardcoded `rejectUnauthorized: false` — disabling TLS certificate validation in production. Changed to environment-aware:
```js
ssl: nodeEnv === 'production'
  ? { rejectUnauthorized: process.env.SSL_REJECT_UNAUTHORIZED !== 'false' }
  : false
```
Development: TLS off (no local CA cert needed). Production: TLS on by default; opt-out via `SSL_REJECT_UNAUTHORIZED=false` if needed.

### 2.4 Rate Limiting on Auth Service
**Files:** [`rate-limit.middleware.js`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/services/auth-service/src/middleware/rate-limit.middleware.js) · [`auth.routes.js`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/services/auth-service/src/routes/auth.routes.js) · [`package.json`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/services/auth-service/package.json)

Added `express-rate-limit` with `rate-limit-redis` (Redis-backed, survives restarts and works across pods):
- **Login:** 10 requests / 15 minutes per IP — returns `429` with `Retry-After`
- **Register:** 5 requests / hour per IP
- Fails open to in-memory store if Redis is unavailable (dev resilience)

### 2.5 CI/CD IAM Least-Privilege
**Files:** [`cicd-policy.tf`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/infra/terraform/modules/iam/cicd-policy.tf) · [`users.tf`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/infra/terraform/modules/iam/users.tf)

Replaced `PowerUserAccess` (near-admin) with a scoped custom policy covering only:
- ECR push/pull on `generapay-*` repositories
- `eks:DescribeCluster` (kubeconfig generation)
- `secretsmanager:GetSecretValue` on `generapay-*` secrets
- S3 read/write on `cloudpay-pro-terraform-state`
- DynamoDB read/write on `cloudpay-pro-terraform-locks`

> ⚠️ Terraform code-only — no `apply` executed.

### 2.6 Security Runbook
**File:** [`docs/security/secret-remediation.md`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/docs/security/secret-remediation.md)

Step-by-step runbook for: AWS credential rotation, RDS master password rotation, JWT secret rotation, Git history purge (`git filter-repo`), team re-clone procedure, enabling GitHub secret scanning + push protection.

---

## Phase 3 — Helm & Kubernetes Correctness

### 3.1 VPA + HPA Conflict Resolved
**File:** [`kubernetes/vpa.yaml`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/kubernetes/vpa.yaml)

All 4 VPAs had `controlledResources: [cpu, memory]` while HPA also manages CPU/memory — a conflict. Removed `controlledResources` from all VPA `resourcePolicy` blocks. VPAs remain with `updateMode: "Off"` and retain min/max bounds for pure recommendation-only operation.

### 3.2 NetworkPolicy Name Collision Fixed
**Files:** [`generapay-dev.yaml`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/kubernetes/networkpolicies/generapay-dev.yaml) · [`generapay-staging.yaml`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/kubernetes/networkpolicies/generapay-staging.yaml) · [`generapay-prod.yaml`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/kubernetes/networkpolicies/generapay-prod.yaml)

Renamed colliding `metadata.name: default-deny` policies to `generapay-dev-default-deny`, `generapay-staging-default-deny`, `generapay-prod-default-deny`. Without this, applying both files to the same namespace would silently overwrite one policy with the other.

### 3.3 Gateway `RELEASE-NAME` Literal Removed
**File:** [`charts/gateway/values.yaml`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/charts/gateway/values.yaml)

Removed the broken `envFrom.configMapRef.name: RELEASE-NAME-gateway-env` literal string that would never resolve. Replaced with `env: {}` placeholder and a comment directing use of Helm values overrides.

### 3.4 ECR Registry Wired in Helm Values
**Files:** [`charts/generapay/values.yaml`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/charts/generapay/values.yaml) · `values-dev.yaml` · `values-staging.yaml` · `values-prod.yaml`

Added clear ECR registry documentation and `TODO` comments with the exact Terraform output format to use (`300042230284.dkr.ecr.us-east-1.amazonaws.com`). Added `latest` tag warning to production values.

### 3.5 `generapay.labels` Helper Added
**File:** [`charts/generapay/templates/_helpers.tpl`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/charts/generapay/templates/_helpers.tpl)

`pdb.yaml`, `hpa.yaml`, and `ingress.yaml` all called `generapay.labels` but the helpers file only defined `cloudpay.labels` (leftover from pre-rename). Added full `generapay.*` alias set. Verified with `helm lint`: **0 charts failed**.

---

## Phase 4 — Gateway Routing Completion

**Files:** [`gateway/src/app.js`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/services/gateway/src/app.js) · [`gateway/src/config/env.js`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/services/gateway/src/config/env.js) · [`docker/.env`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/docker/.env)

The gateway previously proxied only 2 of 10 services. Added all 8 missing authenticated routes:

| Route | Upstream |
|---|---|
| `ANY /api/v1/payments/**` | `payment-service:3003` |
| `ANY /api/v1/transactions/**` | `transaction-service:3004` |
| `ANY /api/v1/ledger/**` | `ledger-service:3005` |
| `ANY /api/v1/notifications/**` | `notification-service:3006` |
| `ANY /api/v1/reports/**` | `reporting-service:3007` |
| `ANY /api/v1/fraud/**` | `fraud-detection:3008` |
| `ANY /api/v1/audit/**` | `audit-service:3009` |

All 8 require JWT `authenticate` middleware. Added a `proxyError` helper for DRY 502 error handling. Validated all 8 upstream URLs at startup. Added all 9 service URLs to `docker/.env`.

---

## Phase 5 — Infrastructure Scaffolding

### Shared JWT Library
**Files:** [`shared/middleware/auth.js`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/shared/middleware/auth.js) · [`shared/index.js`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/shared/index.js) · [`shared/package.json`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/shared/package.json)

Authoritative JWT middleware pinning `algorithms: ['HS256']` — prevents algorithm-substitution attacks. Services can migrate from their local copies to this shared library.

### Kafka Contracts
**Files:** [`messaging/kafka/topics.yaml`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/messaging/kafka/topics.yaml) · [`messaging/kafka/create-topics.sh`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/messaging/kafka/create-topics.sh) · `messaging/schemas/*.json`

8 topics defined: `generapay.payments.created`, `generapay.payments.status_changed`, `generapay.transactions.created`, `generapay.notifications.requested`, `generapay.fraud.assessment_requested`, `generapay.audit.events`, + 2 DLQs. JSON Schema contracts for producer/consumer contracts. Topic bootstrap script for local dev and MSK.

### CI/CD Pipelines
**Files:** [`ci-cd/github-actions/workflows/ci.yml`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/ci-cd/github-actions/workflows/ci.yml) · [`deploy-dev.yml`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/ci-cd/github-actions/workflows/deploy-dev.yml) · [`security-scan.yml`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/ci-cd/github-actions/workflows/security-scan.yml) · [`ci-cd/jenkins/Jenkinsfile`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/ci-cd/jenkins/Jenkinsfile)

- **CI:** Path-filtered matrix build → test → Trivy scan → ECR push (main only) with OIDC (no long-lived keys)
- **Deploy Dev:** Triggered on CI success → Helm upgrade → smoke test → auto-rollback on failure
- **Security Scan:** Weekly Trivy filesystem + tfsec + `npm audit` across all services
- **Jenkinsfile:** Declarative equivalent for teams using Jenkins

### GitOps (Argo CD)
**Files:** [`platform/gitops/argocd/`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/platform/gitops/argocd/)

App-of-apps pattern: one root application manages dev/staging/prod child applications. Dev has `automated: prune+selfHeal`. Staging is manual sync. **Production has no automated sync** — must be triggered explicitly. All environments scoped to the `generapay` AppProject.

### Platform Security
**Files:** [`platform/security/kyverno/policies/`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/platform/security/kyverno/policies/) · [`platform/security/external-secrets/`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/platform/security/external-secrets/)

3 Kyverno admission policies (enforce on staging/prod): disallow `latest` tag, require resource limits, disallow privileged containers. External Secrets `ClusterSecretStore` and `ExternalSecret` wiring `generapay-dev-secrets` from AWS Secrets Manager into `generapay-runtime-secrets` Kubernetes Secret.

### Operational Scripts
**Files:** [`scripts/smoke-test.sh`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/scripts/smoke-test.sh) · [`scripts/db-migrate.sh`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/scripts/db-migrate.sh) · [`scripts/rollback.sh`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/scripts/rollback.sh)

- **smoke-test.sh:** Validates health + 401 on all protected routes. Used by CI deploy job.
- **db-migrate.sh:** Applies `data/init/*.sql` in order against a target DB URL.
- **rollback.sh:** Helm rollback with environment-aware kubeconfig update, prod confirmation prompt, and post-rollback smoke test.

---

## Phase 6 — Application Completeness

### Kafka Producers
**Files:** [`payment-service/src/messaging/kafka.producer.js`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/services/payment-service/src/messaging/kafka.producer.js) · [`transaction-service/src/messaging/kafka.producer.js`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/services/transaction-service/src/messaging/kafka.producer.js)

Both services now publish events after successful creates:
- `generapay.payments.created` on payment creation
- `generapay.payments.status_changed` on status update
- `generapay.transactions.created` on transaction creation

Fire-and-forget pattern — Kafka failure never blocks the payment/transaction response. Fail-open in dev (`KAFKA_REQUIRED=false`), fail-fast in prod (`KAFKA_REQUIRED=true`).

### Kafka Consumers
**Files:** [`notification-service/src/messaging/kafka.consumer.js`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/services/notification-service/src/messaging/kafka.consumer.js) · [`fraud-detection/src/messaging/kafka.consumer.js`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/services/fraud-detection/src/messaging/kafka.consumer.js)

- **Notification consumer:** Subscribes to `payments.created` and `notifications.requested`. Auto-notifies user on payment creation. Retries 3× with backoff; sends to DLQ on exhaustion.
- **Fraud consumer:** Subscribes to `transactions.created`, automatically triggers fraud assessment on every new transaction. DLQ on assessment failure.

### Frontend ProtectedRoute
**Files:** [`frontend/src/components/ProtectedRoute.jsx`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/services/frontend/src/components/ProtectedRoute.jsx) · [`frontend/src/App.jsx`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/services/frontend/src/App.jsx)

Created `ProtectedRoute` component that redirects unauthenticated users to `/login`. Dashboard, Payments, and Transactions routes are now wrapped — the admin portal already had this, the user frontend did not.

### Audit Log Immutability
**File:** [`data/init/02-audit-immutability.sql`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/data/init/02-audit-immutability.sql)

PostgreSQL triggers block `UPDATE`, `DELETE`, and `TRUNCATE` on `audit.logs` at the database level — independent of application logic. Row-Level Security enabled: only `INSERT` and `SELECT` policies defined; `UPDATE`/`DELETE` denied by default. Applied after `01-schemas.sql`.

### Ledger Integer Arithmetic
**File:** [`ledger-service/src/services/ledger.service.js`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/services/ledger-service/src/services/ledger.service.js)

Replaced `Math.abs(totalDebits - totalCredits) > 0.000001` floating-point comparison with integer subunit arithmetic (`× 10^8`). Financial values are now compared as integers — `0.1 + 0.2 === 0.3` is false in IEEE 754; as integers `10000000 + 20000000 === 30000000` is always correct.

---

## Phase 7 — Observability

### Prometheus Metrics (10 services)
**Files:** `services/*/src/middleware/metrics.middleware.js` · `services/*/src/app.js`

Every service now has:
- `GET /metrics` → Prometheus text exposition
- `collectDefaultMetrics()` — Node.js event loop lag, GC, memory, active handles
- `<service>_http_request_duration_seconds` histogram (with route labels)
- `<service>_http_requests_total` counter

### Structured Logging (10 services)
**Files:** `services/*/src/middleware/logger.middleware.js`

`pino` replaces `console.log` everywhere. Sensitive fields (`authorization`, `cookie`, `password`, `token`) are redacted to `[REDACTED]` before any log is written. Pretty-prints in dev, JSON in production for Loki ingestion.

### Log Aggregation
**Files:** [`platform/monitoring/loki/loki-config.yaml`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/platform/monitoring/loki/loki-config.yaml) · [`platform/monitoring/promtail/promtail-config.yaml`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/platform/monitoring/promtail/promtail-config.yaml)

Loki v3.2 with TSDB schema v13. Promtail auto-discovers Docker containers labelled with `com.docker.compose.project=generapay`, extracts `level` and `service` labels from pino JSON, ships to Loki.

### Grafana
**Files:** [`platform/monitoring/grafana/`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/platform/monitoring/grafana/)

Provisioned automatically on startup:
- **Services Overview dashboard:** Gateway request rate, P95 latency, 5xx error rate
- **Kafka Overview dashboard:** Consumer group lag per topic
- Datasources: Prometheus (default) + Loki

### Docker Monitoring Stack
**File:** [`docker/docker-compose.monitoring.yml`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/docker/docker-compose.monitoring.yml)

Added `loki` and `promtail` services. Updated `grafana` to mount provisioning and dashboard directories automatically. Added `loki-data` named volume.

### OpenTelemetry Collector
**File:** [`platform/observability/otel-collector-config.yaml`](file:///home/elv-ownz/Documents/Project/cloudpay-pro/platform/observability/otel-collector-config.yaml)

Receives traces via OTLP (gRPC :4317, HTTP :4318), applies memory limiter + batch processor, exports to Tempo in production and debug in dev.

---

## Summary: Files Changed

| Phase | New files | Modified files |
|---|---|---|
| 2 — Security | 3 | 18 |
| 3 — Helm/K8s | 0 | 8 |
| 4 — Gateway | 0 | 3 |
| 5 — Infrastructure | 26 | 0 |
| 6 — Application | 5 | 11 |
| 7 — Observability | 24 | 11 |
| **Total** | **58** | **51** |

---

## Remaining Manual Actions

> [!IMPORTANT]
> **`helm dependency update charts/generapay`** must be run before the first `helm install`. Sub-charts are referenced as `file://` local paths — they need packaging first.

> [!IMPORTANT]
> **Set ECR registry + image tags** in `charts/generapay/values-dev.yaml` (and staging/prod) before any Kubernetes deployment.

> [!IMPORTANT]
> **Rotate credentials and purge Git history** following `docs/security/secret-remediation.md`. AWS Account ID `300042230284` is in committed `infra/bootstrap/terraform.tfstate`.

> [!NOTE]
> **`npm install` in each service** is needed to pick up new dependencies (`express-rate-limit`, `ioredis`, `rate-limit-redis`, `kafkajs`, `prom-client`, `pino`, `pino-pretty`).

> [!NOTE]
> **GitHub OIDC role** `arn:aws:iam::300042230284:role/generapay-github-actions` must be created before the CI workflow can push to ECR without long-lived keys.
