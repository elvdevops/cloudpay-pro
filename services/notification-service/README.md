# GeneraPay - Notification Service

The notification service is responsible for delivering user notifications across supported communication channels.

## Responsibilities

The service handles:

- Email notifications
- SMS notifications
- Push notifications
- Notification persistence
- Notification delivery status
- Notification history
- Idempotency
- Provider abstraction

## Architecture

```text
Payment Service
      |
Transaction Service
      |
Other GeneraPay Services
      |
      v
Notification Service
      |
      +----------+----------+
      |          |          |
      v          v          v
    Email      SMS        Push
