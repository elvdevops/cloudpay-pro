const pool = require("../config/database");

async function findById(id) {
  const query = `
    SELECT
      id,
      payment_reference,
      user_id,
      amount,
      currency,
      payment_method,
      description,
      status,
      idempotency_key,
      created_at,
      updated_at
    FROM payments
    WHERE id = $1
    LIMIT 1
  `;

  const result = await pool.query(
    query,
    [id]
  );

  return result.rows[0] || null;
}

async function findByReference(
  paymentReference
) {
  const query = `
    SELECT
      id,
      payment_reference,
      user_id,
      amount,
      currency,
      payment_method,
      description,
      status,
      idempotency_key,
      created_at,
      updated_at
    FROM payments
    WHERE payment_reference = $1
    LIMIT 1
  `;

  const result = await pool.query(
    query,
    [paymentReference]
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
      payment_reference,
      user_id,
      amount,
      currency,
      payment_method,
      description,
      status,
      idempotency_key,
      created_at,
      updated_at
    FROM payments
    WHERE
      user_id = $1
      AND idempotency_key = $2
    LIMIT 1
  `;

  const result = await pool.query(
    query,
    [
      userId,
      idempotencyKey
    ]
  );

  return result.rows[0] || null;
}

async function createPayment({
  paymentReference,
  userId,
  amount,
  currency,
  paymentMethod,
  description,
  idempotencyKey
}) {
  const query = `
    INSERT INTO payments (
      payment_reference,
      user_id,
      amount,
      currency,
      payment_method,
      description,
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
      'PENDING',
      $7
    )
    RETURNING
      id,
      payment_reference,
      user_id,
      amount,
      currency,
      payment_method,
      description,
      status,
      idempotency_key,
      created_at,
      updated_at
  `;

  const result = await pool.query(
    query,
    [
      paymentReference,
      userId,
      amount,
      currency,
      paymentMethod,
      description,
      idempotencyKey
    ]
  );

  return result.rows[0];
}

async function updateStatus(
  paymentId,
  status,
  userId
) {
  const query = `
    UPDATE payments
    SET
      status = $1,
      updated_at = NOW()
    WHERE id = $2 AND user_id = $3
    RETURNING
      id,
      payment_reference,
      user_id,
      amount,
      currency,
      payment_method,
      description,
      status,
      idempotency_key,
      created_at,
      updated_at
  `;

  const result = await pool.query(
    query,
    [status, paymentId, userId]
  );

  return result.rows[0] || null;
}

module.exports = {
  findById,
  findByReference,
  findByIdempotencyKey,
  createPayment,
  updateStatus
};
