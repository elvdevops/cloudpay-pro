# CloudPay Pro - Audit Service

The Audit Service records security, authentication, payment, transaction, fraud, administrative, and system events across CloudPay Pro.

## Responsibilities

The service provides:

- Audit event creation
- Security event tracking
- Authentication auditing
- Payment auditing
- Transaction auditing
- Fraud event auditing
- User activity auditing
- Administrative activity auditing
- Resource-based audit history
- Actor-based audit history
- Service-based audit history

## Event Types

Supported event types:

- AUTHENTICATION
- AUTHORIZATION
- PAYMENT
- TRANSACTION
- FRAUD
- USER
- ADMIN
- SYSTEM
- SECURITY

## Actor Types

- USER
- SERVICE
- ADMIN
- SYSTEM

## Statuses

- SUCCESS
- FAILED
- PENDING

## Architecture

```text
CloudPay Services
       |
       |
       v
 Audit Service
       |
       v
 PostgreSQL
