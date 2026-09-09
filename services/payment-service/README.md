# CloudPay Pro - Payment Service

Core payment processing microservice for CloudPay Pro.

## Responsibilities

The payment service is responsible for:

- Creating payments
- Validating payment requests
- Generating payment references
- Tracking payment status
- Idempotency protection
- Payment method validation
- Currency validation
- Payment provider integration boundary

## Architecture

```text
Client
   |
   v
Gateway
   |
   v
Payment Service
   |
   +----------------+
   |                |
   v                v
PostgreSQL     Future Payment
               Provider
