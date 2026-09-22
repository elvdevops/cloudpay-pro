# Services — Implementation Summary

**Date:** 2026-09-22  
**Scope:** `services/` (all 10 Node.js/Express backends) · `shared/` (shared middleware package)  
**Preceded by:** [Services Technical Analysis](./2026-09-21-services-technical-analysis.md)

---

## Overview

This document summarises the improvements applied to all GeneraPay backend services
following the technical analysis. Every change is confined to the `services/` and
`shared/` directories as agreed.

---

## 1. Shared Middleware Package (`shared/`)

A canonical shared middleware layer was established under `shared/middleware/`. Each
service's local middleware files now delegate to these via relative `require()` paths,
eliminating copy-paste drift across 10 services.

| Module | Exports | Notes |
|--------|---------|-------|
| `shared/middleware/logger.js` | `{ logger, requestLogger }` | Pino logger with redaction of Authorization, cookie, password, token fields |
| `shared/middleware/error.js` | `{ errorHandler }` | 4-arg Express error handler; uses `pino` instead of `console.error` |
| `shared/middleware/metrics.js` | `{ create(prefix) }` | Prom-client factory — one isolated Registry per service; preserves service-specific metric names |
| `shared/middleware/role.js` | `{ requireRole(...roles) }` | Case-insensitive RBAC route guard; placed after `authenticate` |
| `shared/middleware/auth.js` | `{ authenticate }` | Already existed; HS256-pinned JWT verify with clean `slice(7)` token extraction |

`shared/package.json` updated with `pino`, `pino-pretty`, `prom-client` as runtime
dependencies. `npm install` run in `shared/` to populate `shared/node_modules/`.

---

## 2. Critical Bug Fixes — `app.js` (all 10 services)

### 2a. SyntaxError — 5 services could not start

The following services had `require` calls split by injected lines, producing a
`SyntaxError` that prevented the Node.js process from starting at all:

- `ledger-service`
- `fraud-detection`
- `notification-service`
- `audit-service`
- `reporting-service`

**Fix:** All five `app.js` files fully rewritten with all imports at the top.

### 2b. Imports used before declaration — 2 services

`payment-service` and `transaction-service` referenced `requestLogger`,
`metricsMiddleware`, and `initProducer` before the corresponding `require` statements
appeared in the file.

**Fix:** Imports moved to top of file.

### 2c. `/metrics` route buried inside `/health` callback — all 10 services

The `app.get('/metrics', metricsHandler)` call was nested inside the `/health` handler's
callback body, making it dead code. Prometheus scraping returned nothing on every service.

**Fix:** `/health` route closed, then `/metrics` registered as a top-level route.

### 2d. Missing middleware in chain — 5 services

The five services that had a SyntaxError also had an incomplete middleware chain
(`requestLogger` and `metricsMiddleware` not applied).

**Fix:** Full chain now applied on all services:
```
helmet → requestLogger → metricsMiddleware → cors → compression → express.json
```

### 2e. `compression` added — all 10 services

`compression ^1.8.x` added to each service's `package.json` and installed.

---

## 3. Per-Service Middleware — Delegated to Shared

All 10 services × 4 middleware files = 40 files replaced with thin re-exports:

```js
// auth.middleware.js
module.exports = require('../../../../shared/middleware/auth');

// logger.middleware.js
module.exports = require('../../../../shared/middleware/logger');

// error.middleware.js
module.exports = require('../../../../shared/middleware/error');

// metrics.middleware.js  — each service passes its own metric prefix
module.exports = require('../../../../shared/middleware/metrics').create('payment_service');
```

Metric prefixes preserved per service: `auth_service`, `payment_service`,
`transaction_service`, `api_gateway`, `ledger_service`, `user_service`,
`fraud_detection`, `notification_service`, `audit_service`, `reporting_service`.

---

## 4. Security Fixes

### 4a. Self-service KYC blocked (CRITICAL)

`PATCH /me/kyc` in `user-service` had only `authenticate` middleware — any logged-in
user could elevate their own KYC status. Fixed by adding `requireRole('admin')`.

### 4b. Reporting endpoints locked to admins (HIGH)

All 7 routes in `reporting-service` (dashboard, transactions, payments, fraud, revenue)
were accessible to any authenticated user. Fixed by adding `requireRole('admin')` to all.

### 4c. Audit read routes locked to admins (MEDIUM)

GET routes in `audit-service` (search by resource, actor, service, and lookup by ID)
now require `requireRole('admin')`. The `POST /` write route remains authenticated-only
so internal services can still emit audit events.

### 4d. Gateway — CORS origin restriction

`cors()` with no options replaced by `cors({ origin: allowedOrigins })` where
`allowedOrigins` is parsed from the `ALLOWED_ORIGINS` environment variable
(comma-separated). Empty in development = allow all; set to specific domains in
production.

### 4e. Gateway — Global rate limiting

Added `express-rate-limit` global limiter: **200 requests per 15 minutes per IP**.
Returns `{ error: 'Too many requests. Please try again later.' }` with standard
`RateLimit-*` headers.

---

## 5. Bug Fixes

| Bug | File | Fix |
|-----|------|-----|
| `getFraudSummary` queried non-existent `fraud_checks` table | `reporting-service/src/repositories/report.repository.js` | Changed to `fraud_assessments` |
| `assessTransaction` forwarded entire `req.body` to service layer | `fraud-detection/src/controllers/fraud.controller.js` | Destructure and pass only 8 known fields |
| `updateProfile` accepted arbitrary body fields | `user-service/src/controllers/user.controller.js` | Whitelist 5 fields; validate type and max length |
| `SELECT *` / `RETURNING *` in audit repository | `audit-service/src/repositories/audit.repository.js` | Explicit column list via `AUDIT_LOG_COLUMNS` constant |

---

## 6. Infrastructure

### Frontend Dockerfile hardened

`services/frontend/Dockerfile` now runs nginx as the non-root `nginx` user, matching
the already-hardened `admin-portal` image pattern:

```dockerfile
RUN mkdir -p /tmp/client_temp ... && chown -R nginx:nginx /tmp /usr/share/nginx/html
USER nginx
```

### Jest module resolution

Each service's `package.json` gains `"jest": { "modulePaths": ["<rootDir>/node_modules"] }`
so Jest can resolve the shared middleware's dependencies (pino, prom-client, etc.) from
the service's own `node_modules` when traversing relative paths.

---

## 7. Test Results

| Service | Tests | Outcome |
|---------|-------|---------|
| fraud-detection | 4/4 | ✅ pass |
| notification-service | 3/3 | ✅ pass |
| audit-service | 5/5 | ✅ pass |
| ledger-service | 3/3 | ✅ pass |
| user-service | 3/3 | ✅ pass |
| payment-service | 4/4 | ✅ pass |
| transaction-service | 4/4 | ✅ pass |
| reporting-service | 5/5 | ✅ pass (was 3/5 before role case-sensitivity fix) |
| gateway | 0 tests | — |
| auth-service | 3 fail | ⚠️ Pre-existing: `ioredis` throws `Stream isn't writeable` when Redis is unavailable in the test environment. The failing file (`rate-limit.middleware.js`) was not modified. Mock Redis in Jest to fix. |

All 10 `app.js` files pass `node --check` (syntax verification).

---

## 8. Post-Deployment Actions Required

1. **Set `ALLOWED_ORIGINS`** on the gateway before production deployment:
   ```
   ALLOWED_ORIGINS=https://app.yourdomain.com,https://admin.yourdomain.com
   ```
2. **Rebuild Docker images** (or run `npm install` in each service directory) to pick up
   the new `compression` package.
3. **Mock Redis in auth-service tests** to resolve the pre-existing CI failure without
   requiring a live Redis instance.
