'use strict';

const pool = require('../config/database');

// Explicit column list — avoids exposing future internal/sensitive columns via SELECT *
const AUDIT_LOG_COLUMNS = `
  id,
  event_type,
  action,
  actor_id,
  actor_type,
  service,
  resource_type,
  resource_id,
  status,
  ip_address,
  user_agent,
  metadata,
  created_at
`;

async function createAuditEvent({
  eventType,
  action,
  actorId,
  actorType,
  service,
  resourceType,
  resourceId,
  status,
  ipAddress,
  userAgent,
  metadata,
}) {
  const query = `
    INSERT INTO audit_logs (
      event_type,
      action,
      actor_id,
      actor_type,
      service,
      resource_type,
      resource_id,
      status,
      ip_address,
      user_agent,
      metadata
    )
    VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11)
    RETURNING ${AUDIT_LOG_COLUMNS}
  `;

  const result = await pool.query(query, [
    eventType,
    action,
    actorId,
    actorType,
    service,
    resourceType,
    resourceId,
    status,
    ipAddress,
    userAgent,
    metadata ? JSON.stringify(metadata) : null,
  ]);

  return result.rows[0];
}


async function findById(id) {
  const query = `
    SELECT ${AUDIT_LOG_COLUMNS}
    FROM audit_logs
    WHERE id = $1
  `;

  const result = await pool.query(query, [id]);
  return result.rows[0] || null;
}


async function findByResource({ resourceType, resourceId, limit = 50 }) {
  const query = `
    SELECT ${AUDIT_LOG_COLUMNS}
    FROM audit_logs
    WHERE resource_type = $1
      AND resource_id = $2
    ORDER BY created_at DESC
    LIMIT $3
  `;

  const result = await pool.query(query, [resourceType, resourceId, limit]);
  return result.rows;
}


async function findByActor({ actorId, limit = 50 }) {
  const query = `
    SELECT ${AUDIT_LOG_COLUMNS}
    FROM audit_logs
    WHERE actor_id = $1
    ORDER BY created_at DESC
    LIMIT $2
  `;

  const result = await pool.query(query, [actorId, limit]);
  return result.rows;
}


async function findByService({ service, limit = 50 }) {
  const query = `
    SELECT ${AUDIT_LOG_COLUMNS}
    FROM audit_logs
    WHERE service = $1
    ORDER BY created_at DESC
    LIMIT $2
  `;

  const result = await pool.query(query, [service, limit]);
  return result.rows;
}


module.exports = {
  createAuditEvent,
  findById,
  findByResource,
  findByActor,
  findByService,
};
