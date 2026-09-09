# CloudPay Pro - User Service

User profile and account management microservice for CloudPay Pro.

## Responsibilities

The user service is responsible for:

- User profiles
- Personal information
- Contact information
- Address information
- KYC status
- Account status
- User profile updates

## Authentication

The service expects a JWT issued by the CloudPay authentication service.

JWTs are supplied through:

```text
Authorization: Bearer <token>
