# CloudPay Pro - API Gateway

The API Gateway is the single HTTP entry point for clients communicating with CloudPay Pro microservices.

## Responsibilities

The gateway is responsible for:

- Routing API requests
- JWT validation
- Request authentication
- CORS
- Security headers
- Exposing gateway health information
- Hiding internal service locations from clients

## Architecture

```text
                     Client
                       |
                       v
               +---------------+
               | API Gateway   |
               |    :3000      |
               +-------+-------+
                       |
          +------------+------------+
          |                         |
          v                         v
   +-------------+           +-------------+
   | Auth Service|           | User Service|
   |    :3001    |           |    :3002    |
   +-------------+           +-------------+
