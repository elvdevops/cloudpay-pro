# CloudPay Pro - Auth Service

Authentication microservice for the CloudPay Pro fintech platform.

## Responsibilities

The auth service is responsible for:

- User registration
- User login
- Password hashing
- JWT authentication
- Authentication token validation
- Retrieving the authenticated user
- Authentication-related security controls

## Technology

- Node.js
- Express
- PostgreSQL
- JWT
- bcryptjs
- Jest
- Supertest
- Docker

## Project Structure

```text
auth-service/
├── Dockerfile
├── package.json
├── src/
│   ├── controllers/
│   ├── routes/
│   ├── services/
│   ├── repositories/
│   ├── middleware/
│   ├── config/
│   └── app.js
├── tests/
└── README.md
