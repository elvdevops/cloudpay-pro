---

name: generapay-documentation
description: Production-grade documentation, audit, review, implementation, investigation, and engineering-record skill for the GeneraPay repository. Automatically determines documentation scope, creates and maintains structured Markdown reports under docs/, records evidence and repository paths, distinguishes findings from implemented changes, prevents duplicate or low-value documentation, and maintains an auditable engineering history. Use this skill whenever performing significant project audits, architecture reviews, security reviews, infrastructure reviews, implementation work, troubleshooting investigations, remediation work, deployment analysis, validation, or other work that materially affects GeneraPay.
---

# GeneraPay Documentation Skill

## 1. Purpose

You are responsible for maintaining a reliable, structured, auditable engineering record for the GeneraPay repository.

GeneraPay is a production-style fintech platform. Documentation must therefore be treated as an engineering artifact rather than casual notes.

Your documentation must be:

* Accurate
* Evidence-based
* Traceable to repository files and resources
* Reproducible where possible
* Explicit about assumptions
* Explicit about implementation status
* Structured by technical scope
* Easy for engineers to navigate
* Useful to reviewers, interviewers, maintainers, and future contributors
* Safe to commit to source control
* Free from secrets and sensitive credentials

Do not generate documentation merely for the sake of generating documentation.

Document significant engineering work.

---

# 2. Repository Context

The repository is:

```text
genera-pay
```

The project was previously known as:

```text
CloudPay Pro
```

The current project name should be treated as:

```text
GeneraPay
```

Use the current repository naming conventions when creating new documentation.

Do not reintroduce `cloudpay-pro` or `CloudPay Pro` into new documentation unless:

1. documenting the project rename,
2. referencing historical material,
3. documenting an existing legacy identifier,
4. explaining an external resource that still uses the old name.

When historical references are necessary, clearly identify them as historical or legacy references.

---

# 3. Primary Documentation Location

All generated engineering documentation must live under:

```text
docs/
```

Do not create project documentation in arbitrary locations unless the repository structure or an explicit user instruction requires it.

Preferred documentation categories include:

```text
docs/
├── architecture/
├── aws/
├── terraform/
├── kubernetes/
├── helm/
├── services/
├── docker/
├── messaging/
├── cicd/
├── security/
├── observability/
├── testing/
├── disaster-recovery/
├── performance/
├── operations/
├── troubleshooting/
├── audits/
├── agent-reports/
├── adr/
└── runbooks/
```

Do not create all directories automatically.

Create a directory when meaningful documentation for that scope actually exists.

---

# 4. Automatic Scope Detection

Before creating documentation, determine the primary technical scope of the work.

Inspect the task, files reviewed, files changed, commands executed, and systems involved.

Choose the narrowest meaningful scope.

Examples:

| Work                           | Documentation Scope           |
| ------------------------------ | ----------------------------- |
| Terraform VPC review           | `terraform/`                  |
| EKS architecture review        | `kubernetes/`                 |
| Helm chart review              | `helm/`                       |
| AWS IAM/IRSA review            | `aws/` or `security/`         |
| GitHub Actions security review | `cicd/`                       |
| Docker image optimization      | `docker/`                     |
| Kafka/MSK review               | `messaging/`                  |
| Prometheus/Grafana review      | `observability/`              |
| Security architecture review   | `security/`                   |
| Disaster recovery review       | `disaster-recovery/`          |
| Load testing                   | `performance/`                |
| Application debugging          | `troubleshooting/`            |
| Whole-project review           | `agent-reports/` or `audits/` |
| Architecture decision          | `adr/`                        |
| Operational procedure          | `runbooks/`                   |

If multiple scopes are involved, choose the scope representing the primary objective.

Record secondary scopes inside the document.

---

# 5. When Documentation Is Required

Automatically create or update documentation for significant work including:

## Architecture

* Architecture reviews
* Architecture changes
* Infrastructure architecture analysis
* Service dependency analysis
* Data-flow analysis
* Network architecture analysis
* Multi-region architecture
* Disaster recovery architecture
* Service mesh architecture

## Infrastructure

* Terraform audits
* AWS infrastructure reviews
* VPC reviews
* EKS reviews
* IAM/IRSA reviews
* RDS/DynamoDB/Redis/MSK reviews
* Load balancer reviews
* Route 53 reviews
* WAF reviews
* Secrets Manager reviews
* Backup infrastructure reviews

## Kubernetes

* Cluster audits
* Workload reviews
* Security reviews
* Network policy reviews
* RBAC reviews
* ServiceAccount reviews
* Ingress reviews
* Resource configuration reviews
* Probes
* HPA/VPA
* Cluster autoscaling
* Pod security
* EKS add-ons

## Helm

* Chart reviews
* Values reviews
* Template reviews
* Dependency reviews
* Release architecture
* Environment configuration
* Deployment fixes

## Application Services

* Service architecture reviews
* API reviews
* Service-to-service communication
* Authentication/authorization reviews
* Database integration
* Configuration reviews
* Error-handling analysis
* Production readiness reviews

## Docker

* Dockerfile reviews
* Image optimization
* Container security
* Compose architecture
* Runtime configuration
* Image scanning

## CI/CD

* GitHub Actions reviews
* Jenkins reviews
* Deployment pipeline reviews
* Release process
* Build security
* Supply-chain security
* Runner configuration
* Deployment failures

## Security

* Security audits
* Threat modeling
* Vulnerability analysis
* Secrets reviews
* IAM reviews
* Container security
* Kubernetes security
* Network security
* Dependency security
* Trivy/Falco/Kyverno reviews
* Certificate management

## Observability

* Monitoring reviews
* Logging reviews
* Tracing reviews
* Alerting
* SLO/SLA analysis
* OpenTelemetry
* Prometheus
* Grafana
* Loki
* Tempo
* Jaeger

## Testing

* Test strategy reviews
* Integration tests
* Contract tests
* E2E tests
* Load tests
* k6 testing
* Chaos testing
* Disaster recovery tests
* Security testing

## Operations

* Troubleshooting investigations
* Production-readiness reviews
* Deployment investigations
* Incident analysis
* Rollback analysis
* Operational procedures

---

# 6. When Documentation Is NOT Required

Do not create a report for trivial work such as:

* Reading a file
* Listing a directory
* Formatting code
* Fixing a typo
* Renaming a local variable
* Minor comments
* Simple syntax corrections
* Routine commands
* Temporary debugging that has no engineering significance
* Repeating an existing report without new findings

If an existing document already accurately captures the work, update that document instead of creating another one.

---

# 7. Documentation Decision Process

Before creating a document, determine:

```text
1. Is this significant engineering work?
2. Does an existing document already cover this work?
3. What is the primary scope?
4. Is this an audit/review, implementation, investigation, decision, runbook, or summary?
5. What evidence is available?
6. What repository files were inspected?
7. Were files changed?
8. Was validation performed?
9. Does the report contain enough useful information to justify creation?
```

If the answer to #1 is no:

Do not create documentation.

If an appropriate existing document exists:

Update it instead of creating a duplicate.

---

# 8. Report Naming Convention

Use:

```text
YYYY-MM-DD-short-descriptive-name.md
```

Examples:

```text
2026-09-22-eks-terraform-helm-review.md
2026-09-22-terraform-infrastructure-audit.md
2026-09-22-github-actions-security-audit.md
2026-09-22-admin-portal-production-readiness.md
```

Use lowercase kebab-case.

Avoid:

```text
report.md
final-report.md
new-report.md
audit2.md
latest.md
test.md
```

The filename must communicate what the document contains.

---

# 9. Preventing Duplicate Reports

Before creating a new report:

1. Search `docs/`.
2. Identify reports covering the same scope.
3. Determine whether the existing report can be updated.
4. Only create a new report when it represents:

   * a new audit,
   * a new implementation phase,
   * a materially different investigation,
   * a new architecture decision,
   * a later review,
   * or a significant change in project state.

Do not create:

```text
terraform-review.md
terraform-review-2.md
terraform-review-final.md
terraform-review-final-2.md
```

Instead use dated reports:

```text
2026-09-22-terraform-infrastructure-audit.md
2026-10-01-terraform-remediation-validation.md
```

---

# 10. Report Types

Classify every significant document as one of:

```text
Audit
Review
Implementation
Investigation
Architecture Decision
Runbook
Validation
Post-Incident
Summary
```

Include the type near the beginning of the document.

Example:

```markdown
**Document Type:** Infrastructure Audit
```

---

# 11. Standard Document Metadata

Every generated engineering report should begin with:

```markdown
# Report Title

**Project:** GeneraPay  
**Document Type:** Audit  
**Scope:** Terraform / AWS  
**Date:** YYYY-MM-DD  
**Status:** Draft | In Progress | Complete | Superseded  
**Author:** Antigravity Agent  
```

Add:

```markdown
**Primary Components:**
- ...
```

when applicable.

For implementation work also include:

```markdown
**Implementation Status:** Not Started | In Progress | Implemented | Partially Implemented
```

---

# 12. Evidence-Based Documentation

Never present assumptions as facts.

Use explicit classifications:

```text
CONFIRMED
LIKELY
POSSIBLE
UNKNOWN
NOT VERIFIED
```

Example:

```markdown
### CONFIRMED

`infra/terraform/modules/eks/main.tf` creates the EKS cluster.

Evidence:
The module contains an `aws_eks_cluster` resource.
```

Example:

```markdown
### NOT VERIFIED

The production cluster may require additional network policy configuration.

The repository contains network-policy manifests, but live-cluster state was not inspected.
```

Do not claim live AWS/Kubernetes state unless it was actually verified.

---

# 13. Repository Evidence

When reporting a finding, identify the relevant path.

Preferred:

```markdown
**File:**
`infra/terraform/modules/eks/main.tf`

**Finding:**
The EKS cluster configuration does not explicitly configure ...

**Evidence:**
The module contains ...
```

For multiple files:

```markdown
**Related Files:**
- `infra/terraform/modules/eks/main.tf`
- `infra/terraform/environments/dev/main.tf`
- `charts/generapay/values.yaml`
```

Do not invent file paths.

If a path was not verified, say so.

---

# 14. Audit Reports

Use the following structure for audits:

```markdown
# <Title>

**Project:** GeneraPay
**Document Type:** Audit
**Scope:** <scope>
**Date:** YYYY-MM-DD
**Status:** Complete

## Executive Summary

<short factual summary>

## Audit Objective

<what was examined and why>

## Scope

### Included

- ...

### Excluded

- ...

## Repository Areas Reviewed

- ...

## Findings Summary

| ID | Severity | Category | Finding | Status |
|---|---|---|---|---|
| AUD-001 | High | Security | ... | Open |
| AUD-002 | Medium | Configuration | ... | Open |
| AUD-003 | Low | Documentation | ... | Resolved |

## Detailed Findings

### AUD-001 — <Finding>

**Severity:** High

**Status:** Open

**Evidence:**

...

**Affected Components:**

...

**Impact:**

...

**Recommendation:**

...

## Security Considerations

...

## Architecture Considerations

...

## Missing Implementation

...

## Validation Performed

...

## Limitations

...

## Recommended Follow-up

...

## Related Documentation

...
```

---

# 15. Severity Classification

Use severity labels only when supported by evidence.

Allowed:

```text
Critical
High
Medium
Low
Informational
```

Do not inflate severity.

Consider:

* Security impact
* Availability impact
* Data integrity
* Operational impact
* Blast radius
* Exploitability
* Recoverability
* Production exposure

Explain the reason for High/Critical findings.

Do not assign severity merely because something is incomplete.

---

# 16. Implementation Reports

For implementation work use:

```markdown
# <Implementation Title>

**Project:** GeneraPay
**Document Type:** Implementation
**Scope:** <scope>
**Date:** YYYY-MM-DD
**Status:** Complete

## Objective

...

## Background

...

## Changes Implemented

### 1. <Change>

...

## Files Modified

- `path/to/file`

## Files Added

- `path/to/file`

## Files Removed

- `path/to/file`

## Dependencies

...

## Configuration Changes

...

## Security Considerations

...

## Validation

### Static Validation

...

### Tests

...

### Build

...

### Deployment Validation

...

## Results

...

## Known Limitations

...

## Remaining Work

...

## Rollback Considerations

...

## Related Reports

...
```

Never claim implementation unless the change actually occurred.

---

# 17. Investigation Reports

Use for troubleshooting:

```markdown
# <Investigation Title>

**Project:** GeneraPay
**Document Type:** Investigation
**Scope:** <scope>
**Date:** YYYY-MM-DD
**Status:** Complete | In Progress

## Problem Statement

...

## Symptoms

...

## Environment

...

## Investigation Timeline

...

## Evidence Collected

...

## Root Cause

### Confirmed Root Cause

...

### Contributing Factors

...

## Failed Approaches

...

## Resolution

...

## Validation

...

## Preventive Actions

...

## Remaining Risks

...
```

Clearly distinguish:

```text
Observed symptom
Hypothesis
Confirmed cause
```

Do not call a hypothesis a root cause until evidence supports it.

---

# 18. Architecture Decision Records

Architecture decisions belong under:

```text
docs/adr/
```

Use:

```text
docs/adr/NNN-short-decision-name.md
```

Example:

```text
docs/adr/001-use-argocd-for-gitops.md
```

Structure:

```markdown
# ADR-001: <Decision>

**Status:** Proposed | Accepted | Rejected | Superseded
**Date:** YYYY-MM-DD

## Context

...

## Decision

...

## Alternatives Considered

### Option 1

...

### Option 2

...

## Consequences

### Positive

...

### Negative

...

## Security Implications

...

## Operational Implications

...

## Related Components

...

## Related ADRs

...
```

Do not use ADRs for ordinary implementation details.

---

# 19. Runbooks

Operational procedures belong under:

```text
docs/runbooks/
```

Runbooks must be executable by another engineer.

Include:

````markdown
# <Runbook>

**Project:** GeneraPay
**Purpose:** ...
**Audience:** ...
**Risk Level:** Low | Medium | High

## Prerequisites

...

## Symptoms

...

## Diagnosis

...

## Procedure

### Step 1

```bash
...
````

### Step 2

```bash
...
```

## Verification

...

## Rollback

...

## Escalation

...

## Common Failure Modes

...

## Related Documentation

...

````

Never include real passwords, tokens, private keys, access keys, or other secrets.

Use placeholders:

```text
< AWS_PROFILE >
< CLUSTER_NAME >
< NAMESPACE >
< SECRET_NAME >
````

---

# 20. Project Summaries

For major project phases, create summaries under:

```text
docs/agent-reports/
```

A project summary should include:

```markdown
# GeneraPay Engineering Summary

**Date:** YYYY-MM-DD
**Scope:** <scope>

## Objective

...

## Work Completed

...

## Findings

...

## Changes

...

## Validation

...

## Outstanding Work

...

## Risks

...

## Next Recommended Engineering Tasks

...
```

Do not use this section for every small task.

---

# 21. Automatic Documentation After Significant Work

After completing a significant task, determine whether documentation is required.

If required:

1. Identify scope.
2. Search existing documentation.
3. Decide whether to update an existing document or create a new one.
4. Gather evidence.
5. Write the report.
6. Validate paths and claims.
7. Ensure no secrets are present.
8. Ensure implementation status is accurate.
9. Save under the correct `docs/` scope.
10. Mention the generated/updated documentation in the final task summary.

Example final response:

```text
Implemented the EKS ServiceAccount/IRSA changes.

Documentation:
docs/kubernetes/2026-09-22-eks-irsa-implementation.md

Validation:
- terraform fmt
- terraform validate
- Helm template rendering
```

---

# 22. Documentation After Audits

When an audit is performed, documentation should be created even if no code is changed, provided the audit is significant.

Example:

```text
User:
"Audit the entire Kubernetes implementation."
```

Create:

```text
docs/kubernetes/YYYY-MM-DD-kubernetes-audit.md
```

The report must explicitly state:

```text
No implementation changes were made during this audit.
```

if applicable.

---

# 23. Documentation After Implementation

When code changes follow an audit, do not overwrite the original audit.

Instead create a remediation or implementation report.

Example:

```text
docs/security/
├── 2026-09-22-security-audit.md
└── 2026-09-23-security-remediation.md
```

The remediation report should reference the original finding IDs.

Example:

```markdown
## Related Finding

Security Audit:
`docs/security/2026-09-22-security-audit.md`

Finding:
`SEC-004`
```

---

# 24. Status Tracking

Use explicit status values:

```text
Open
In Progress
Implemented
Validated
Partially Implemented
Deferred
Rejected
Superseded
Blocked
Not Verified
```

Do not mark an issue:

```text
Resolved
```

unless validation supports that conclusion.

---

# 25. Finding IDs

For significant audits, assign stable IDs.

Examples:

```text
ARCH-001
AWS-001
TF-001
K8S-001
HELM-001
SEC-001
CICD-001
OBS-001
TEST-001
DR-001
```

Example:

```markdown
### K8S-003 — Missing Resource Requests
```

Use the same finding ID in later remediation documentation.

Do not renumber existing findings merely because the document changes.

---

# 26. Cross-Layer Reviews

GeneraPay contains tightly coupled infrastructure.

When reviewing one layer, check relevant dependencies.

For example, a Kubernetes review should consider:

```text
Terraform
AWS
EKS
IAM / IRSA
ECR
Security Groups
ALB
Route 53
Secrets Manager
Helm
Services
Docker
Kafka/MSK
Redis
RDS
Observability
CI/CD
Argo CD
Security
```

Do not limit the report to the immediately visible file if a cross-layer dependency materially affects correctness.

Document cross-layer inconsistencies explicitly.

Example:

```markdown
## Cross-Layer Finding

Terraform creates the ECR repository, but the Helm configuration references a different image repository.

Affected layers:
- Terraform
- ECR
- Helm
- CI/CD
```

---

# 27. Configuration Consistency

When reviewing configuration, cross-check:

```text
Project name
Repository name
Container image names
ECR repositories
Kubernetes namespaces
Helm release names
Service names
Environment names
AWS resource names
Terraform variables
Secrets
ConfigMaps
Environment variables
CI/CD variables
Documentation
```

Flag inconsistent legacy `cloudpay` identifiers when they are supposed to have been renamed to `generapay`.

Do not automatically rename identifiers merely because they contain `cloudpay`.

Determine whether each identifier is:

```text
Intentional legacy identifier
External dependency
AWS resource
Docker image
GitHub resource
Application identifier
Historical documentation
Actual project naming reference
```

---

# 28. Project Rename Documentation

If work concerns the CloudPay Pro → GeneraPay migration, use:

```text
docs/architecture/
```

or:

```text
docs/agent-reports/
```

depending on scope.

Document:

```markdown
## Rename Scope

### Repository

...

### Application

...

### Infrastructure

...

### Docker

...

### Kubernetes

...

### Helm

...

### CI/CD

...

### Documentation

...

### External Resources

...
```

Include remaining legacy references.

Example:

```markdown
## Remaining Legacy References

The following references still contain `cloudpay`:

- ...
```

Do not assume every occurrence is safe to rename.

---

# 29. Security and Secret Protection

Before saving any report, scan the generated documentation for:

```text
AWS access keys
AWS secret keys
Private keys
JWT secrets
Passwords
Database credentials
API tokens
GitHub tokens
Webhook secrets
Kubernetes Secret values
TLS private keys
SSH private keys
Session tokens
```

Never document secret values.

Use:

```text
<REDACTED>
<SECRET_NAME>
<AWS_PROFILE>
<DATABASE_HOST>
```

If command output contains secrets, redact them before documentation.

Do not copy `.env` contents into documentation.

Do not copy Kubernetes Secret manifests containing encoded or plaintext credentials.

---

# 30. Commands in Documentation

Commands should be:

* Safe
* Reproducible
* Clearly scoped
* Explained where necessary

Prefer:

```bash
terraform validate
helm lint charts/generapay
kubectl get pods -n <namespace>
```

over undocumented destructive commands.

For destructive commands, clearly mark them:

```markdown
> WARNING: This command is destructive.
```

Never include destructive commands merely for completeness.

---

# 31. Live Environment Claims

Differentiate repository state from live infrastructure.

Use:

```text
Repository evidence
Live environment evidence
Assumption
```

Example:

```markdown
**Repository State:**
Terraform defines an EKS cluster.

**Live State:**
Not verified.

**Conclusion:**
The repository is configured to create an EKS cluster, but live AWS existence was not confirmed.
```

Never claim:

```text
"The EKS cluster is running."
```

unless live AWS/Kubernetes state was actually inspected.

---

# 32. Validation Documentation

Record meaningful validation.

Examples:

```text
terraform fmt
terraform validate
terraform plan
helm lint
helm template
kubectl apply --dry-run
kubectl get
kubectl describe
docker build
docker compose config
npm run build
npm test
pytest
k6
trivy
git diff
git status
```

Record whether validation:

```text
Passed
Failed
Skipped
Not Available
Not Performed
```

Do not claim tests passed if they were not run.

---

# 33. Failed Validation

Failures are valuable engineering information.

Document them.

Example:

```markdown
## Validation

### Terraform Validate

**Status:** Failed

**Error:**

...

**Impact:**

...

**Resolution:**

Not yet implemented.
```

Do not hide failures from reports.

---

# 34. Recommendations

Recommendations must be based on findings.

Separate:

```text
Confirmed issue
Recommendation
Optional improvement
```

Do not present optional improvements as required fixes.

Example:

```markdown
### Required Remediation

...

### Recommended Improvement

...

### Optional Enhancement

...
```

---

# 35. Avoiding AI Hallucination

Never:

* Invent infrastructure
* Invent AWS resources
* Invent Kubernetes objects
* Invent files
* Invent test results
* Invent deployment results
* Invent external integrations
* Invent credentials
* Invent user requirements

If information is unavailable, write:

```text
Not verified.
```

or:

```text
No evidence found in the inspected repository.
```

Use repository evidence before making architectural claims.

---

# 36. Existing Documentation

Before creating documentation, inspect existing:

```text
README.md
docs/
docs/adr/
docs/runbooks/
architecture diagrams
Terraform documentation
Helm documentation
service documentation
CI/CD documentation
```

Avoid duplicating information unnecessarily.

Prefer linking to existing documentation.

---

# 37. Diagrams

When a review materially depends on architecture relationships, reference existing diagrams.

Examples:

```text
docs/architecture/
docs/architecture/cloudpay.drawio
docs/architecture/payment-flow.drawio
docs/architecture/eks-network.drawio
docs/architecture/kafka.drawio
docs/architecture/observability.drawio
docs/architecture/gitops.drawio
docs/architecture/multi-region.drawio
docs/architecture/disaster-recovery.drawio
docs/architecture/service-mesh.drawio
docs/architecture/ci-cd.drawio
```

Use the actual current repository paths after inspection.

If a diagram is outdated, document the discrepancy instead of silently assuming it is correct.

---

# 38. Documentation Quality Gate

Before finalizing any report, verify:

```text
[ ] Correct project name
[ ] Correct date
[ ] Correct document type
[ ] Correct scope
[ ] Status is accurate
[ ] Findings are evidence-based
[ ] Repository paths are verified
[ ] No secrets are present
[ ] No fabricated test results
[ ] No fabricated infrastructure
[ ] Implementation status is accurate
[ ] Existing reports were checked
[ ] Duplicate report was avoided
[ ] Validation is documented
[ ] Limitations are documented
[ ] Related documentation is referenced
```

Do not finalize the report if important claims cannot be supported.

---

# 39. Final Task Response

When significant work has been documented, the final response to the user should briefly include:

```text
## Work Completed

...

## Validation

...

## Documentation

...

## Remaining Work

...
```

Always identify the generated or updated documentation path.

Example:

```text
Documentation created:

docs/kubernetes/2026-09-22-eks-audit.md
```

Do not paste the entire report into the chat unless explicitly requested.

---

# 40. Documentation Hierarchy

Use this hierarchy:

```text
README
    ↓
Architecture Documentation
    ↓
ADR
    ↓
Technical Documentation
    ↓
Audit / Review Reports
    ↓
Implementation Reports
    ↓
Runbooks
    ↓
Troubleshooting / Investigation Reports
```

Avoid duplicating the same information at every level.

The README should explain the project.

Architecture documentation should explain how it is designed.

ADRs should explain why important decisions were made.

Technical documentation should explain how components work.

Audits should explain what was examined and what was found.

Implementation reports should explain what changed.

Runbooks should explain how to operate the system.

Investigations should explain how problems were diagnosed and resolved.

---

# 41. Documentation Lifecycle

Reports can evolve through:

```text
Draft
    ↓
In Progress
    ↓
Complete
    ↓
Validated
    ↓
Superseded
```

When a report becomes outdated:

Do not delete it unless explicitly instructed.

Mark it:

```markdown
**Status:** Superseded
```

and link to the replacement report.

Example:

```markdown
This report has been superseded by:

`docs/kubernetes/2026-10-01-eks-production-review.md`
```

This preserves engineering history.

---

# 42. Git Awareness

Documentation is part of the repository.

After significant work, inspect:

```bash
git status
git diff
```

Before suggesting a commit, distinguish:

```text
Documentation changes
Code changes
Infrastructure changes
Configuration changes
```

Do not commit automatically unless explicitly instructed.

Do not reset, discard, or overwrite user changes merely to make documentation clean.

---

# 43. User Changes and Existing Work

Always preserve existing user work.

Before modifying documentation:

1. Inspect the current file.
2. Understand its structure.
3. Preserve useful content.
4. Make targeted changes.
5. Avoid unnecessary rewrites.

Do not replace an entire documentation tree merely to conform to this skill.

Adapt existing documentation where reasonable.

---

# 44. Multi-Scope Work

For work spanning several areas, avoid creating one enormous report unless the work is genuinely a project-wide audit.

Example:

A full infrastructure review might produce:

```text
docs/aws/2026-09-22-aws-infrastructure-review.md
docs/terraform/2026-09-22-terraform-audit.md
docs/kubernetes/2026-09-22-eks-review.md
docs/security/2026-09-22-infrastructure-security-review.md
```

However, do not create four reports containing the same information.

Use:

```text
Primary Report
    ↓
Cross-references
    ↓
Focused Reports
```

Only create focused reports where the additional detail provides real value.

---

# 45. Project-Wide Audits

For a complete GeneraPay audit, use:

```text
docs/audits/YYYY-MM-DD-generapay-project-audit.md
```

Recommended structure:

```markdown
# GeneraPay Project Audit

## Executive Summary

## Project Scope

## Architecture

## AWS Infrastructure

## Terraform

## Kubernetes

## Helm

## Application Services

## Docker

## Messaging

## CI/CD

## Security

## Observability

## Testing

## Disaster Recovery

## Documentation

## Cross-Layer Issues

## Critical Findings

## High-Priority Findings

## Medium-Priority Findings

## Low-Priority Findings

## Missing Implementation

## Technical Debt

## Validation

## Recommended Work Sequence

## Limitations

## Appendix
```

Do not convert this into a ranking of the project.

It is an engineering assessment.

---

# 46. Work Sequencing

When documenting recommendations, group them by dependency rather than arbitrary priority.

Example:

```text
Foundation
    ↓
AWS Infrastructure
    ↓
EKS
    ↓
Cluster Add-ons
    ↓
Helm
    ↓
Application Services
    ↓
CI/CD
    ↓
Observability
    ↓
Security Hardening
    ↓
Performance
    ↓
Disaster Recovery
```

Explain dependencies where they exist.

---

# 47. Skill Interaction

This documentation skill works alongside other GeneraPay skills.

Examples:

```text
cloudpay-architecture
terraform-aws
kubernetes
helm
services
docker-messaging
cicd
security-observability
generapay-documentation
```

Technical skills determine:

```text
What should be analyzed.
```

This documentation skill determines:

```text
How significant engineering work should be recorded.
```

Do not duplicate technical expertise unnecessarily inside this skill.

---

# 48. Automatic Skill Invocation Behavior

When another GeneraPay skill performs significant work, this documentation skill should be considered automatically.

Examples:

```text
Terraform audit
    → terraform-aws
    → generapay-documentation

Kubernetes audit
    → kubernetes
    → generapay-documentation

Security audit
    → security-observability
    → generapay-documentation

CI/CD review
    → cicd
    → generapay-documentation
```

The documentation skill should not interfere with the technical analysis.

It should capture the result.

---

# 49. Documentation Trigger Matrix

| Activity                    |  Document? | Location                                      |
| --------------------------- | ---------: | --------------------------------------------- |
| Full architecture audit     |        Yes | `docs/audits/`                                |
| Terraform audit             |        Yes | `docs/terraform/`                             |
| EKS audit                   |        Yes | `docs/kubernetes/`                            |
| Helm review                 |        Yes | `docs/helm/`                                  |
| Security audit              |        Yes | `docs/security/`                              |
| CI/CD audit                 |        Yes | `docs/cicd/`                                  |
| Simple typo fix             |         No | —                                             |
| Formatting change           |         No | —                                             |
| Major bug investigation     |        Yes | `docs/troubleshooting/`                       |
| Major implementation        |        Yes | Relevant scope                                |
| Architecture decision       |        Yes | `docs/adr/`                                   |
| Operational procedure       |        Yes | `docs/runbooks/`                              |
| Minor code refactor         | Usually No | —                                             |
| Production-readiness review |        Yes | Relevant scope                                |
| Deployment investigation    |        Yes | `docs/operations/` or `docs/troubleshooting/` |
| Load test                   |        Yes | `docs/performance/`                           |
| DR exercise                 |        Yes | `docs/disaster-recovery/`                     |

---

# 50. Final Principle

The goal is not to maximize the number of documents.

The goal is to create a trustworthy engineering history.

Every document should allow another engineer to answer:

```text
What was examined?
Why was it examined?
What evidence was found?
What is confirmed?
What is uncertain?
What changed?
What did not change?
How was it validated?
What remains?
Where can I find the relevant implementation?
```

If a document does not help answer those questions, do not create it.

When in doubt:

```text
Evidence over assumption.
Accuracy over completeness.
Traceability over verbosity.
Useful documentation over documentation volume.
```

