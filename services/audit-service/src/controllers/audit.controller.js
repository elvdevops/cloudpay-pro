const auditService =
  require(
    "../services/audit.service"
  );


async function createAuditEvent(
  req,
  res,
  next
) {
  try {
    const audit =
      await auditService
        .createAuditEvent({
          ...req.body,

          ipAddress:
            req.ip,

          userAgent:
            req.headers[
              "user-agent"
            ]
        });

    return res
      .status(201)
      .json({
        message:
          "Audit event created successfully",

        audit
      });
  } catch (error) {
    next(error);
  }
}


async function getAuditById(
  req,
  res,
  next
) {
  try {
    const audit =
      await auditService
        .getAuditById(
          req.params.id
        );

    return res.status(200).json({
      audit
    });
  } catch (error) {
    next(error);
  }
}


async function getResourceAudit(
  req,
  res,
  next
) {
  try {
    const audits =
      await auditService
        .getResourceAudit(
          req.query.resourceType,
          req.query.resourceId,
          req.query.limit
        );

    return res.status(200).json({
      audits
    });
  } catch (error) {
    next(error);
  }
}


async function getActorAudit(
  req,
  res,
  next
) {
  try {
    const audits =
      await auditService
        .getActorAudit(
          req.query.actorId,
          req.query.limit
        );

    return res.status(200).json({
      audits
    });
  } catch (error) {
    next(error);
  }
}


async function getServiceAudit(
  req,
  res,
  next
) {
  try {
    const audits =
      await auditService
        .getServiceAudit(
          req.query.service,
          req.query.limit
        );

    return res.status(200).json({
      audits
    });
  } catch (error) {
    next(error);
  }
}


module.exports = {
  createAuditEvent,
  getAuditById,
  getResourceAudit,
  getActorAudit,
  getServiceAudit
};
