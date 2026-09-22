# GeneraPay — Documentation

This directory holds all engineering documentation for the GeneraPay platform.
Folders are organised by scope: general platform-wide reports live under
`engineering-reports/`; reports and audits for a specific layer have their own folder.

```
docs/
├── engineering-reports/   Cross-cutting platform reports, audits, and phase summaries
├── services/              Reports and implementation summaries for the services layer
└── security/              Operational security runbooks and remediation records
```

## Folders

### [`engineering-reports/`](./engineering-reports/README.md)
Platform-wide audits and phase implementation records spanning infrastructure,
Kubernetes, Helm, CI/CD, observability, and security.

### [`services/`](./services/README.md)
Audits and implementation summaries for the Node.js/Express backend services and
shared middleware package.

### [`security/`](./security/)
Operational runbooks — secret rotation, incident response, and remediation records.

| File | Notes |
|------|-------|
| [secret-remediation.md](./security/secret-remediation.md) | Procedure for rotating leaked or placeholder secrets |
