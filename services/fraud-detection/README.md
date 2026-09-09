# CloudPay Pro - Fraud Detection Service

The Fraud Detection Service evaluates transactions and produces a risk score, risk level, and fraud decision.

## Responsibilities

The service handles:

- Transaction risk assessment
- Fraud rule evaluation
- Risk scoring
- Risk classification
- Fraud decisions
- Fraud assessment history
- Transaction velocity checks
- Risk factor reporting

## Risk Model

Transactions receive a score between 0 and 100.

| Score | Risk Level | Decision |
|---:|---|---|
| 0-29 | LOW | ALLOW |
| 30-59 | MEDIUM | REVIEW |
| 60-79 | HIGH | REVIEW |
| 80-100 | CRITICAL | BLOCK |

## Current Fraud Rules

The initial engine evaluates:

- Transaction amount
- New device
- IP reputation
- Previous fraud history
- Transaction velocity

## Architecture

```text
Transaction Service
        |
        v
Fraud Detection
        |
        +----------------+
        | Risk Engine    |
        +----------------+
                |
        +-------+-------+
        |       |       |
        v       v       v
      Score   Level   Decision
