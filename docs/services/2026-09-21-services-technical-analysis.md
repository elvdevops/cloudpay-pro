# GeneraPay Services — Technical Analysis & Improvement Suggestions

> **Read-only analysis. No code was modified.**  
> Scope: All 12 services under `services/` — 9 Node.js/Express backends, 2 React SPAs, 1 API gateway.

---

## Service Health Snapshot

| Service | Can Start? | Auth | Kafka | Metrics | Tests |
|---------|:----------:|:----:|:-----:|:-------:|:-----:|
| [auth-service](file:///home/elv-ownz/Documents/Project/genera-pay/services/auth-service) | ✅ | ✅ JWT + rate-limit | — | ⚠️ broken | 4 |
| [payment-service](file:///home/elv-ownz/Documents/Project/genera-pay/services/payment-service) | ⚠️ ReferenceError | ✅ JWT | ✅ producer | ⚠️ broken | 3 |
| [transaction-service](file:///home/elv-ownz/Documents/Project/genera-pay/services/transaction-service) | ⚠️ ReferenceError | ✅ JWT | ✅ producer | ⚠️ broken | 3 |
| [gateway](file:///home/elv-ownz/Documents/Project/genera-pay/services/gateway) | ✅ | ✅ JWT proxy | — | ⚠️ broken | 4 |
| [ledger-service](file:///home/elv-ownz/Documents/Project/genera-pay/services/ledger-service) | 🔴 SyntaxError | ✅ JWT | — | ❌ missing | 2 |
| [user-service](file:///home/elv-ownz/Documents/Project/genera-pay/services/user-service) | ✅ | ✅ JWT | — | ⚠️ broken | 3 |
| [fraud-detection](file:///home/elv-ownz/Documents/Project/genera-pay/services/fraud-detection) | 🔴 SyntaxError | ✅ JWT | ✅ consumer + DLQ | ❌ missing | ✅ 5 |
| [notification-service](file:///home/elv-ownz/Documents/Project/genera-pay/services/notification-service) | 🔴 SyntaxError | ✅ JWT | ✅ consumer + DLQ | ❌ missing | 2 |
| [audit-service](file:///home/elv-ownz/Documents/Project/genera-pay/services/audit-service) | 🔴 SyntaxError | ✅ JWT | — | ❌ missing | 6 |
| [reporting-service](file:///home/elv-ownz/Documents/Project/genera-pay/services/reporting-service) | 🔴 SyntaxError | ✅ JWT (no RBAC) | — | ❌ missing | 5 |
| [admin-portal](file:///home/elv-ownz/Documents/Project/genera-pay/services/admin-portal) | N/A (SPA) | ✅ ProtectedRoute | — | — | 1 smoke |
| [frontend](file:///home/elv-ownz/Documents/Project/genera-pay/services/frontend) | N/A (SPA) | ✅ ProtectedRoute | — | — | 1 smoke |

---

## Severity-Ranked Issue Index

| # | Severity | Service(s) | Issue |
|---|:--------:|-----------|-------|
| 1 | 🔴 Critical | ledger, fraud, notification, audit, reporting | SyntaxError — 5 services cannot parse/start |
| 2 | 🔴 Critical | All services | `/metrics` route buried inside `/health` callback |
| 3 | 🔴 High | payment, transaction | Middleware used before import → ReferenceError |
| 4 | 🔴 High | All backend services | `JWT_SECRET=change-this-secret` committed in `.env` |
| 5 | 🔴 High | user-service | Self-service KYC: users can verify themselves |
| 6 | 🔴 High | reporting-service | No RBAC: any user can view financial reports |
| 7 | 🟠 Medium | reporting-service | Wrong table name `fraud_checks` vs `fraud_assessments` |
| 8 | 🟠 Medium | All services | CORS wildcard — no origin restriction |
| 9 | 🟠 Medium | gateway | No rate limiting on internet-facing gateway |
| 10 | 🟠 Medium | All backend services | auth/logger/error middleware copy-pasted across 9 services |
| 11 | 🟠 Medium | All services | No schema validation library — manual `if` checks only |
| 12 | 🟠 Medium | error.middleware | `console.error` used instead of pino logger |
| 13 | 🟡 Low | audit-service | No RBAC on write — any user can create audit events |
| 14 | 🟡 Low | All services | `.env` with placeholder credentials committed to repo |
| 15 | 🟡 Low | user-service | `updateProfile` passes unvalidated body fields |
| 16 | 🟡 Low | fraud-detection | `assessTransaction` forwards full `req.body` to service |
| 17 | 🟡 Low | audit-service | `SELECT *` / `RETURNING *` in repository queries |
| 18 | 🟡 Low | All services | No `compression` middleware |
| 19 | 🟡 Low | frontend | Nginx Docker image runs as root (no `USER nginx`) |
| 20 | 🟡 Low | admin-portal, frontend | Single trivial smoke test each |

---

## Issue Details

---

### 🔴 #1 — SyntaxError: 5 Services Cannot Start

**Affected:** [`ledger-service`](file:///home/elv-ownz/Documents/Project/genera-pay/services/ledger-service/src/app.js), [`fraud-detection`](file:///home/elv-ownz/Documents/Project/genera-pay/services/fraud-detection/src/app.js), [`notification-service`](file:///home/elv-ownz/Documents/Project/genera-pay/services/notification-service/src/app.js), [`audit-service`](file:///home/elv-ownz/Documents/Project/genera-pay/services/audit-service/src/app.js), [`reporting-service`](file:///home/elv-ownz/Documents/Project/genera-pay/services/reporting-service/src/app.js)

In each of these `app.js` files, two import lines for metrics/logger middleware were injected **inside** an existing `require()` call's argument position, breaking the JavaScript syntax entirely. Node.js cannot parse these files.

```js
// ❌ Current broken state (ledger-service/src/app.js lines 22–28):
const {
  errorHandler
} = require(
const { metricsMiddleware, metricsHandler } = require('./middleware/metrics.middleware'); // ← invalid mid-require
const { requestLogger } = require('./middleware/logger.middleware');                       // ← invalid mid-require
  "./middleware/error.middleware"
);
```

**Fix:** Move the two middleware imports to the top of the file, outside and before the `errorHandler` require, and then register them in the middleware chain with `app.use(requestLogger)` and `app.use(metricsMiddleware)`.

---

### 🔴 #2 — `/metrics` Route Unreachable on All Services

**Affected:** Every backend service [`app.js`](file:///home/elv-ownz/Documents/Project/genera-pay/services/auth-service/src/app.js#L24-L32)

The `/metrics` route is registered **inside** the `/health` route handler callback, making it dead code that only runs (and silently errors) when `/health` is called. Prometheus scraping is broken on every service.

```js
// ❌ Current (auth-service/src/app.js):
app.get("/health", (req, res) => {
  res.status(200).json({ status: "healthy", ... });

app.get('/metrics', metricsHandler);   // ← inside the /health callback, never a real route
});
```

**Fix:** Close the `/health` handler with `});` before registering `/metrics` as a top-level route:

```js
// ✅ Correct:
app.get('/health', (req, res) => {
  res.status(200).json({ status: 'healthy', ... });
});

app.get('/metrics', metricsHandler);  // top-level route
```

---

### 🔴 #3 — Middleware Used Before Import (payment-service, transaction-service)

**Affected:** [`payment-service/src/app.js`](file:///home/elv-ownz/Documents/Project/genera-pay/services/payment-service/src/app.js#L20-L21), [`transaction-service/src/app.js`](file:///home/elv-ownz/Documents/Project/genera-pay/services/transaction-service/src/app.js#L22-L23)

`requestLogger` and `metricsMiddleware` are called at lines 20-21 but only imported at lines 43-44. While Node.js hoists `var` declarations, the values assigned from `require()` are not available yet — `app.use(requestLogger)` references an undefined identifier and throws a `ReferenceError` at startup.

**Fix:** Move the import statements for `kafka.producer`, `metricsMiddleware`, `metricsHandler`, and `requestLogger` to the top of the file, before `app` is created.

---

### 🔴 #4 — Weak JWT Secret Committed in `.env` Files

**Affected:** All backend services

Every service `.env` file contains:
```env
JWT_SECRET=change-this-secret
DATABASE_URL=postgresql://cloudpay:cloudpay@localhost:5432/cloudpay
```

If any environment (dev, staging, CI) uses these values unmodified, JWT tokens can be forged by anyone who reads the repository.

**Fixes:**
1. Add `.env` to `.gitignore` immediately for all services. Keep only `.env.example` files in the repository.
2. Use a secrets manager (AWS Secrets Manager, Kubernetes External Secrets) to inject real values at deploy time.
3. Consider rotating any secrets that may have been deployed with these values.

> [!CAUTION]
> Never commit `.env` files even with placeholder values — they establish a bad pattern and placeholder values often end up in production.

---

### 🔴 #5 — Self-Service KYC (user-service)

**Affected:** [`user-service`](file:///home/elv-ownz/Documents/Project/genera-pay/services/user-service/src/routes)

`PATCH /api/v1/users/me/kyc` allows any authenticated user to update their own KYC status, including setting it to `"verified"`. KYC is a regulated compliance process — self-certification is not acceptable.

**Fix:** Remove the KYC write endpoint from user-facing routes. KYC status should only be writable by:
- A privileged internal service (e.g., a KYC provider webhook receiver)
- An admin user with a verified `role === "admin"` claim

The `role` claim already exists in the JWT payload — a simple role guard middleware can be added.

---

### 🔴 #6 — No Role-Based Access Control on Reporting Service

**Affected:** [`reporting-service`](file:///home/elv-ownz/Documents/Project/genera-pay/services/reporting-service/src/routes)

Any authenticated user can access:
- `GET /api/v1/reports/dashboard` — platform-wide financial summary
- `GET /api/v1/reports/transactions` — all transaction data
- `GET /api/v1/reports/revenue` — revenue breakdown
- `GET /api/v1/reports/fraud` — fraud summary

The JWT payload already contains a `role` field (set in [`auth.service.js`](file:///home/elv-ownz/Documents/Project/genera-pay/services/auth-service/src/services/auth.service.js#L66-L76)) but it is never checked.

**Fix:** Add a `requireRole('admin')` middleware to all reporting routes (and consider the audit-service too):

```js
function requireRole(...roles) {
  return (req, res, next) => {
    if (!roles.includes(req.user?.role)) {
      return res.status(403).json({ error: 'Forbidden' });
    }
    next();
  };
}
```

---

### 🟠 #7 — Wrong Table Name in Reporting Repository

**Affected:** [`reporting-service/src/repositories/report.repository.js`](file:///home/elv-ownz/Documents/Project/genera-pay/services/reporting-service/src/repositories) ~line 205

`getFraudSummary` queries `FROM fraud_checks`, but the fraud-detection service creates rows in `fraud_assessments`. This query will return empty results or an error in any environment with the real schema.

**Fix:** Change the table reference to `fraud_assessments` to match the schema used by fraud-detection service.

---

### 🟠 #8 — CORS Wildcard on All Services

All services use `app.use(cors())` with no configuration, which sets `Access-Control-Allow-Origin: *`.

**Fix:**
- **Internal services** (ledger, fraud, audit, notification, reporting): Remove CORS entirely — these should only be called server-to-server via the gateway.
- **Gateway**: Restrict to known frontend origins:
  ```js
  app.use(cors({
    origin: process.env.ALLOWED_ORIGINS?.split(',') || [],
    credentials: true,
  }));
  ```

---

### 🟠 #9 — No Rate Limiting on the API Gateway

**Affected:** [`gateway/src/app.js`](file:///home/elv-ownz/Documents/Project/genera-pay/services/gateway/src/app.js)

The gateway is the internet-facing entry point for all API calls. While auth-service applies rate limiting on `/login` and `/register`, the gateway itself has no global throttling. Payment, transaction, and ledger endpoints can be hammered without any circuit breaker.

**Fix:** Add a global rate limiter at the gateway using the existing Redis infrastructure already set up in auth-service:

```js
const rateLimit = require('express-rate-limit');
// Apply before any route — e.g. 200 req/15 min per IP globally
app.use(rateLimit({ windowMs: 15 * 60 * 1000, max: 200, standardHeaders: 'draft-7' }));
```

---

### 🟠 #10 — Shared Middleware Copy-Pasted Across 9 Services

The following files are near-identical duplicates across every backend service:

| File | Services |
|------|----------|
| `auth.middleware.js` | auth, payment, transaction, gateway, ledger, user, fraud, notification, audit, reporting |
| `logger.middleware.js` | All 10 backends |
| `error.middleware.js` | All 10 backends |
| `metrics.middleware.js` | All 10 backends |

A change to JWT validation, log format, or error serialization requires updating 9+ files.

**Fix:** Extract shared middleware into an internal shared package:
```
shared/
  middleware/
    auth.js
    logger.js
    error.js
    metrics.js
```
Reference it as a workspace package in each service's `package.json` using npm workspaces or a monorepo tool (Turborepo, Nx). The `shared/` directory already exists at the repo root.

---

### 🟠 #11 — No Input Validation Library

All validation is hand-rolled with `if (!field)` checks. This leads to:
- Inconsistent error message formats across services
- Silent acceptance of wrong types (e.g., `amount: "abc"` coerced to `NaN` rather than rejected early)
- No protection against excessively large or deeply nested payloads

**Fix:** Adopt **Zod** or **Joi** for schema validation. Define schemas once per request shape and validate at the controller boundary before business logic runs:

```js
// Example with Zod:
const CreatePaymentSchema = z.object({
  amount: z.number().positive(),
  currency: z.enum(['NGN', 'USD', 'GBP', 'EUR']),
  paymentMethod: z.enum(['card', 'bank_transfer', 'wallet']),
  description: z.string().max(500).optional(),
});
```

---

### 🟠 #12 — `console.error` in Error Middleware Instead of Pino

**Affected:** [`error.middleware.js`](file:///home/elv-ownz/Documents/Project/genera-pay/services/auth-service/src/middleware/error.middleware.js#L2) in all services

The global error handler uses `console.error(error)` which bypasses the structured pino logger, creating a split log stream (some logs are JSON via pino, errors are plaintext via console). This breaks log aggregation.

**Fix:** Pass the pino logger instance into the error handler, or use the module-level logger:
```js
const logger = require('../config/logger'); // or however logger is exported
function errorHandler(error, req, res, next) {
  logger.error({ err: error, path: req.path }, 'Unhandled error');
  ...
}
```

---

### 🟡 #13 — Audit Service: No RBAC on Writes

**Affected:** [`audit-service`](file:///home/elv-ownz/Documents/Project/genera-pay/services/audit-service)

Any authenticated user can `POST /api/v1/audit/events` to write audit records, and `GET /api/v1/audit/events` to read all audit logs. Audit logs should be immutable records written only by trusted internal services, readable only by admins.

**Fix:** Same `requireRole('admin')` guard for reads; for writes, consider service-to-service authentication (mTLS or a service token) rather than user JWT.

---

### 🟡 #14 — `.env` Files Committed to Repository

**Affected:** All services

`.env` files exist alongside `.env.example` files in every service directory. Even with placeholder values, committing `.env` files establishes a dangerous pattern.

**Fix:** Add `**/.env` to the root [`.gitignore`](file:///home/elv-ownz/Documents/Project/genera-pay/.gitignore). Keep only `.env.example` in the repository.

---

### 🟡 #15 — `updateProfile` Accepts Unvalidated Body (user-service)

**Affected:** [`user-service`](file:///home/elv-ownz/Documents/Project/genera-pay/services/user-service)

`PATCH /api/v1/users/me` passes `req.body` directly to the service layer. While the repository destructs only known fields, there is no validation of types or lengths (e.g., a `firstName` of 10,000 characters would be accepted).

**Fix:** Add a Zod/Joi schema for profile updates with max-length constraints on string fields.

---

### 🟡 #16 — Fraud Detection: Full `req.body` Forwarded to Service

**Affected:** [`fraud-detection/src/controllers`](file:///home/elv-ownz/Documents/Project/genera-pay/services/fraud-detection/src/controllers)

`assessTransaction(req, res, next)` calls `fraudService.assessTransaction(req.body)` without whitelisting the allowed fields first. An attacker could include extra fields that might interfere with risk scoring logic (e.g., by passing a `riskScore` field that happens to be read somewhere).

**Fix:** Destructure only the known fields from `req.body` before passing to the service, or use a Zod schema to parse/strip unknown keys.

---

### 🟡 #17 — `SELECT *` / `RETURNING *` in Audit Repository

**Affected:** [`audit-service/src/repositories`](file:///home/elv-ownz/Documents/Project/genera-pay/services/audit-service/src/repositories)

Using `SELECT *` or `RETURNING *` exposes all columns including any sensitive or internal ones added in future migrations.

**Fix:** Always specify explicit column lists in SQL queries.

---

### 🟡 #18 — No `compression` Middleware

None of the services gzip/Brotli response bodies. For endpoints returning large lists (transaction history, audit logs, reports), this is wasted bandwidth.

**Fix:** Add `compression` as a dependency and apply it early in the middleware stack:
```js
const compression = require('compression');
app.use(compression());
```

---

### 🟡 #19 — Frontend Docker Image Runs Nginx as Root

**Affected:** [`frontend/Dockerfile`](file:///home/elv-ownz/Documents/Project/genera-pay/services/frontend/Dockerfile)

The admin-portal Dockerfile has `USER nginx`, but the frontend Dockerfile does not, meaning the nginx process runs as root. The admin-portal's approach is the correct one.

**Fix:** Add `USER nginx` (and the necessary `/tmp` directory setup) to the frontend Dockerfile, matching the admin-portal pattern.

---

### 🟡 #20 — Trivial Test Coverage on SPAs and Minimal Coverage Elsewhere

| Service | Coverage |
|---------|----------|
| admin-portal | 1 smoke test: "renders GeneraPay Admin" |
| frontend | 1 smoke test: renders app |
| auth-service | 4 tests — only unauthenticated rejections |
| payment-service | 3 tests — only unauthenticated rejections |
| transaction-service | 3 tests — only unauthenticated rejections |
| fraud-detection | ✅ Best — 5 tests including unit tests of `calculateRisk` |

**Fix priorities:**
1. Add repository-mocked unit tests for the business logic in each service (especially ledger double-entry, payment idempotency, fraud scoring).
2. Add integration tests that mock the DB pool (use `pg-mem` or `testcontainers`).
3. Add authenticated happy-path tests for each main operation.

---

## What Is Already Done Well ✅

These are genuine strengths worth preserving:

1. **Repository pattern with fully parameterized SQL** — zero SQL injection risk found across all 9 backends.
2. **Idempotency handling** on every create operation (payments, transactions, ledger, notifications) — correctly scoped to `(userId, idempotencyKey)`.
3. **Ledger double-entry enforcement** with integer arithmetic (`Math.round(amount * 10^8)`) to avoid float errors, wrapped in a DB transaction (BEGIN/COMMIT/ROLLBACK).
4. **Fail-fast env validation** at startup — every `env.js` throws immediately if required vars are missing.
5. **Pino structured logging** with sensitive field redaction (`authorization`, `password`, `token`) in auth-service.
6. **Kafka DLQ patterns** in fraud-detection and notification-service with retry back-off.
7. **Express 5** adopted across all backends — the latest major version with better async error handling.
8. **Docker multi-stage builds** with `npm ci --omit=dev` and least-privilege users in most images.
9. **Redis-backed rate limiting** for auth endpoints (login, register) with in-memory fallback.
10. **Defensive 404 masking** on auth failures in payment/transaction services (returns 404 "not found" instead of 403 to prevent resource enumeration).
11. **Idiomatic Kafka event envelope** — all events include `eventId`, `eventType`, `version`, `timestamp`, `payload`.
12. **Graceful Kafka degradation** — if Kafka is unavailable and not required, services still start and serve HTTP.

---

## Suggested Fix Priority Order

```
Phase 1 — Restore broken services (days):
  [#1] Fix SyntaxErrors in 5 app.js files
  [#2] Move /metrics route out of /health callback (all services)
  [#3] Fix import order in payment-service and transaction-service

Phase 2 — Security (week 1):
  [#4] Remove .env files from git, rotate JWT_SECRET
  [#5] Remove self-service KYC endpoint
  [#6] Add requireRole('admin') to reporting-service routes
  [#8] Configure CORS with explicit origins on gateway
  [#9] Add global rate limiting to gateway

Phase 3 — Code quality / DRY (week 2):
  [#10] Extract shared middleware into shared/ package
  [#11] Adopt Zod/Joi for input validation
  [#12] Use pino logger in error handler

Phase 4 — Polish (ongoing):
  [#7] Fix wrong table name in reporting repository
  [#13] Add RBAC to audit-service
  [#15,16] Validate profile update and fraud assess inputs
  [#18] Add compression middleware
  [#19] Add USER nginx to frontend Dockerfile
  [#20] Expand test coverage
```
