const repository =
  require(
    "../repositories/audit.repository"
  );


const EVENT_TYPES = [
  "AUTHENTICATION",
  "AUTHORIZATION",
  "PAYMENT",
  "TRANSACTION",
  "FRAUD",
  "USER",
  "ADMIN",
  "SYSTEM",
  "SECURITY"
];


const STATUSES = [
  "SUCCESS",
  "FAILED",
  "PENDING"
];


const ACTOR_TYPES = [
  "USER",
  "SERVICE",
  "ADMIN",
  "SYSTEM"
];


function createError(
  message,
  statusCode
) {
  const error =
    new Error(message);

  error.statusCode =
    statusCode;

  return error;
}


function validateAuditEvent(
  event
) {
  const requiredFields = [
    "eventType",
    "action",
    "service"
  ];

  for (
    const field
    of requiredFields
  ) {
    if (
      event[field] ===
      undefined ||
      event[field] ===
      null ||
      event[field] === ""
    ) {
      throw createError(
        `${field} is required`,
        400
      );
    }
  }


  if (
    !EVENT_TYPES.includes(
      event.eventType
    )
  ) {
    throw createError(
      `Invalid event type. Allowed values: ${EVENT_TYPES.join(", ")}`,
      400
    );
  }


  if (
    event.status &&
    !STATUSES.includes(
      event.status
    )
  ) {
    throw createError(
      `Invalid status. Allowed values: ${STATUSES.join(", ")}`,
      400
    );
  }


  if (
    event.actorType &&
    !ACTOR_TYPES.includes(
      event.actorType
    )
  ) {
    throw createError(
      `Invalid actor type. Allowed values: ${ACTOR_TYPES.join(", ")}`,
      400
    );
  }
}


async function createAuditEvent(
  event
) {
  validateAuditEvent(
    event
  );

  return repository
    .createAuditEvent({
      eventType:
        event.eventType,

      action:
        event.action,

      actorId:
        event.actorId || null,

      actorType:
        event.actorType ||
        "SYSTEM",

      service:
        event.service,

      resourceType:
        event.resourceType ||
        null,

      resourceId:
        event.resourceId ||
        null,

      status:
        event.status ||
        "SUCCESS",

      ipAddress:
        event.ipAddress ||
        null,

      userAgent:
        event.userAgent ||
        null,

      metadata:
        event.metadata ||
        null
    });
}


async function getAuditById(
  id
) {
  const audit =
    await repository
      .findById(id);

  if (!audit) {
    throw createError(
      "Audit event not found",
      404
    );
  }

  return audit;
}


async function getResourceAudit(
  resourceType,
  resourceId,
  limit
) {
  if (
    !resourceType ||
    !resourceId
  ) {
    throw createError(
      "resourceType and resourceId are required",
      400
    );
  }

  const parsedLimit =
    Math.min(
      Number(limit) || 50,
      100
    );

  return repository
    .findByResource({
      resourceType,
      resourceId,
      limit:
        parsedLimit
    });
}


async function getActorAudit(
  actorId,
  limit
) {
  if (!actorId) {
    throw createError(
      "actorId is required",
      400
    );
  }

  const parsedLimit =
    Math.min(
      Number(limit) || 50,
      100
    );

  return repository
    .findByActor({
      actorId,
      limit:
        parsedLimit
    });
}


async function getServiceAudit(
  service,
  limit
) {
  if (!service) {
    throw createError(
      "service is required",
      400
    );
  }

  const parsedLimit =
    Math.min(
      Number(limit) || 50,
      100
    );

  return repository
    .findByService({
      service,
      limit:
        parsedLimit
    });
}


module.exports = {
  createAuditEvent,
  getAuditById,
  getResourceAudit,
  getActorAudit,
  getServiceAudit
};
