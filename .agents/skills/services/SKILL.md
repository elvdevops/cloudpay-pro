---
name: services
description: Develop and maintain GeneraPay application services and portals. Use for Node.js service code, API routes, controllers, repositories, middleware, configuration, tests, Dockerfiles, frontend/admin portal code, service contracts, health checks, and service-to-service integration.
---

# Services Skill

## Services

The application layer includes:

- `frontend`
- `admin-portal`
- `gateway`
- `auth-service`
- `user-service`
- `payment-service`
- `transaction-service`
- `ledger-service`
- `notification-service`
- `reporting-service`
- `fraud-detection`
- `audit-service`

## Rules

- Inspect the existing service before adding files or abstractions.
- Preserve the established Node.js project structure and naming conventions.
- Keep business logic out of HTTP route definitions where the existing architecture separates controllers/services/repositories.
- Validate input at service boundaries.
- Return consistent API error responses.
- Never log passwords, tokens, authorization headers, card data, private keys, or other sensitive values.
- Keep configuration in environment variables/config modules rather than hard-coding environment-specific values.
- Provide a useful health/readiness endpoint for container orchestration.
- Keep graceful shutdown behavior for HTTP servers and messaging clients.
- Handle database, Redis, and Kafka connections with explicit failure/retry behavior appropriate to the service.
- Use idempotency for payment/transaction operations where required by the domain.
- Preserve auditability for security-sensitive and financial operations.

## Frontend/admin portal

For Vite React applications:

- Preserve the existing component/page/layout/context/service structure.
- Keep API calls in the existing service layer.
- Do not expose backend secrets in frontend environment variables.
- Use public environment variables only for values intentionally exposed to the browser.
- Keep routing and authentication behavior consistent with the existing application.
- Run the existing test/build commands after changes.

## Testing

For code changes, consider the appropriate level:

- unit tests for isolated logic
- integration tests for database/messaging/API behavior
- contract tests for service boundaries
- E2E tests for user workflows

Do not rewrite working tests merely to make them pass unless the expected behavior has intentionally changed.
