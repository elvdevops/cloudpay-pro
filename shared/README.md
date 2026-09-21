# @generapay/shared

Shared utilities and middleware for GeneraPay microservices.

## Usage

Install locally (until a private registry is set up):
```bash
npm install file:../../shared
```

## Modules

- `shared/middleware/auth.js` — JWT Bearer token verification (HS256, algorithm-pinned)

## Note

Each service currently contains its own copy of `auth.middleware.js`.
Migrate services to use this shared library to eliminate algorithm drift risk.
