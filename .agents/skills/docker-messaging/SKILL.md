---
name: docker-messaging
description: Maintain GeneraPay containerization and Kafka/messaging integration. Use for Dockerfiles, Compose environments, local development, Kafka topics, producers/consumers, schemas, dead-letter queues, service connectivity, and container runtime troubleshooting.
---

# Docker and Messaging Skill

## Docker scope

Primary paths:
- `services/*/Dockerfile`
- `docker/`
- `.dockerignore` files where present

The local stack may combine:
- `docker-compose.yml`
- `docker-compose.local.yml`
- `docker-compose.kafka.yml`
- `docker-compose.monitoring.yml`

## Docker rules

- Keep production images small and reproducible.
- Use the repository's established Node.js base image/version unless there is a reason to change it.
- Do not bake secrets into images.
- Do not copy unnecessary source, credentials, `.env` files, or build artifacts into images.
- Expose/listen on the actual application port.
- Use health checks where the existing runtime supports them.
- Prefer non-root execution when compatible with the service.
- Keep Compose service names and networks consistent with application configuration.
- Treat Compose as local development infrastructure, not a replacement for EKS production architecture.

## Kafka scope

Primary paths:
- `messaging/kafka/`
- `messaging/schemas/`
- `data/kafka/`
- service Kafka integration code

## Kafka rules

- Keep topic names consistent across producers and consumers.
- Define schemas/contracts for important events.
- Design consumers to tolerate duplicate delivery where the architecture requires it.
- Use dead-letter queues for messages that cannot be processed after the intended retry policy.
- Preserve ordering assumptions explicitly; do not assume Kafka ordering across unrelated partitions.
- Avoid putting secrets or unnecessary sensitive data into events.
- When changing an event contract, check all producers, consumers, schemas, tests, and documentation.

## Troubleshooting

For connection failures, verify in order:

1. Container/service name resolution.
2. Listener/bootstrap server configuration.
3. Port exposure and network membership.
4. Kafka broker readiness.
5. Topic existence/configuration.
6. Client authentication if enabled.
7. Producer/consumer configuration.
8. Application logs.

Do not solve a Kafka DNS problem by changing application code before checking the Compose/Kubernetes network configuration.
