const pool =
  require("../config/database");


async function findById(
  notificationId
) {
  const query = `
    SELECT
      id,
      user_id,
      notification_type,
      channel,
      recipient,
      subject,
      message,
      metadata,
      status,
      provider,
      provider_message_id,
      error_message,
      idempotency_key,
      created_at,
      sent_at,
      updated_at
    FROM notifications
    WHERE id = $1
    LIMIT 1
  `;

  const result =
    await pool.query(
      query,
      [notificationId]
    );

  return result.rows[0] || null;
}


async function findByIdempotencyKey(
  userId,
  idempotencyKey
) {
  const query = `
    SELECT
      id,
      user_id,
      notification_type,
      channel,
      recipient,
      subject,
      message,
      metadata,
      status,
      provider,
      provider_message_id,
      error_message,
      idempotency_key,
      created_at,
      sent_at,
      updated_at
    FROM notifications
    WHERE
      user_id = $1
      AND idempotency_key = $2
    LIMIT 1
  `;

  const result =
    await pool.query(
      query,
      [
        userId,
        idempotencyKey
      ]
    );

  return result.rows[0] || null;
}


async function createNotification({
  userId,
  notificationType,
  channel,
  recipient,
  subject,
  message,
  metadata,
  idempotencyKey
}) {
  const query = `
    INSERT INTO notifications (
      user_id,
      notification_type,
      channel,
      recipient,
      subject,
      message,
      metadata,
      status,
      idempotency_key
    )
    VALUES (
      $1,
      $2,
      $3,
      $4,
      $5,
      $6,
      $7,
      'PENDING',
      $8
    )
    RETURNING
      id,
      user_id,
      notification_type,
      channel,
      recipient,
      subject,
      message,
      metadata,
      status,
      idempotency_key,
      created_at,
      updated_at
  `;

  const result =
    await pool.query(
      query,
      [
        userId || null,
        notificationType,
        channel,
        recipient,
        subject || null,
        message,
        metadata || null,
        idempotencyKey
      ]
    );

  return result.rows[0];
}


async function markAsSent(
  notificationId,
  provider,
  providerMessageId
) {
  const query = `
    UPDATE notifications
    SET
      status = 'SENT',
      provider = $2,
      provider_message_id = $3,
      sent_at = NOW(),
      updated_at = NOW()
    WHERE id = $1
    RETURNING *
  `;

  const result =
    await pool.query(
      query,
      [
        notificationId,
        provider,
        providerMessageId || null
      ]
    );

  return result.rows[0];
}


async function markAsFailed(
  notificationId,
  errorMessage
) {
  const query = `
    UPDATE notifications
    SET
      status = 'FAILED',
      error_message = $2,
      updated_at = NOW()
    WHERE id = $1
    RETURNING *
  `;

  const result =
    await pool.query(
      query,
      [
        notificationId,
        errorMessage
      ]
    );

  return result.rows[0];
}


async function listUserNotifications(
  userId,
  limit = 50
) {
  const query = `
    SELECT
      id,
      user_id,
      notification_type,
      channel,
      recipient,
      subject,
      message,
      metadata,
      status,
      provider,
      provider_message_id,
      error_message,
      created_at,
      sent_at,
      updated_at
    FROM notifications
    WHERE user_id = $1
    ORDER BY created_at DESC
    LIMIT $2
  `;

  const result =
    await pool.query(
      query,
      [
        userId,
        limit
      ]
    );

  return result.rows;
}


module.exports = {
  findById,
  findByIdempotencyKey,
  createNotification,
  markAsSent,
  markAsFailed,
  listUserNotifications
};
