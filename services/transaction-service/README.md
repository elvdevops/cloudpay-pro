# CloudPay Pro - Transaction Service

Transaction processing microservice for CloudPay Pro.

## Responsibilities

The transaction service is responsible for:

- Creating financial transactions
- Validating transaction requests
- Generating transaction references
- Tracking transaction status
- Idempotency protection
- Transaction type validation
- Currency validation
- Source and destination account validation
- Linking transactions to payments

## Important Boundary

The transaction service does NOT directly modify account balances.

Financial accounting belongs to the ledger service.

```text
Payment Service
       |
       v
Transaction Service
       |
       v
Ledger Service
