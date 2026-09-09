# CloudPay Pro - Reporting Service

The Reporting Service provides aggregated financial, transaction, payment, fraud, and operational reports for CloudPay Pro.

## Responsibilities

The service provides:

- Transaction summaries
- Payment summaries
- Daily transaction reports
- Daily payment reports
- Fraud summaries
- Revenue summaries
- Dashboard reporting

## Architecture

```text
Payment Service
       |
       |
Transaction Service
       |
       |
Ledger Service
       |
       |
Fraud Detection
       |
       v
Reporting Service
       |
       v
PostgreSQL
