const pool = require("../config/database");

async function findById(id) {
  const query = `
    SELECT
      id,
      transaction_reference,
      payment_id,
      user_id,
      transaction_type,
      amount,
      currency,
      source_account,
      destination_account,
      status,
      description,
      idempotency_key,
      created_at,
      updated_at
    FROM transactions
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
  transactionReference
) {
  const query = `
    SELECT
      id,
      transaction_reference,
      payment_id,
      user_id,
      transaction_type,
      amount,
      currency,
      source_account,
      destination_account,
      status,
      description,
      idempotency_key,
      created_at,
      updated_at
    FROM transactions
    WHERE transaction_reference = $1
    LIMIT 1
  `;

  const result = await pool.query(
    query,
    [transactionReference]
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
      transaction_reference,
      payment_id,
      user_id,
      transaction_type,
      amount,
      currency,
      source_account,
      destination_account,
      status,
      description,
      idempotency_key,
      created_at,
      updated_at
    FROM transactions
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

async function findByPaymentId(
  paymentId,
  userId
) {
  const query = `
    SELECT
      id,
      transaction_reference,
      payment_id,
      user_id,
      transaction_type,
      amount,
      currency,
      source_account,
      destination_account,
      status,
      description,
      idempotency_key,
      created_at,
      updated_at
    FROM transactions
    WHERE
      payment_id = $1
      AND user_id = $2
    ORDER BY created_at DESC
  `;

  const result = await pool.query(
    query,
    [
      paymentId,
      userId
    ]
  );

  return result.rows;
}

async function createTransaction({
  transactionReference,
  paymentId,
  userId,
  transactionType,
  amount,
  currency,
  sourceAccount,
  destinationAccount,
  description,
  idempotencyKey
}) {
  const query = `
    INSERT INTO transactions (
      transaction_reference,
      payment_id,
      user_id,
      transaction_type,
      amount,
      currency,
      source_account,
      destination_account,
      status,
      description,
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
      $8,
      'PENDING',
      $9,
      $10
    )
    RETURNING
      id,
      transaction_reference,
      payment_id,
      user_id,
      transaction_type,
      amount,
      currency,
      source_account,
      destination_account,
      status,
      description,
      idempotency_key,
      created_at,
      updated_at
  `;

  const result = await pool.query(
    query,
    [
      transactionReference,
      paymentId || null,
      userId,
      transactionType,
      amount,
      currency,
      sourceAccount || null,
      destinationAccount || null,
      description || null,
      idempotencyKey
    ]
  );

  return result.rows[0];
}

async function updateStatus(
  transactionId,
  status,
  userId
) {
  const query = `
    UPDATE transactions
    SET
      status = $1,
      updated_at = NOW()
    WHERE id = $2 AND user_id = $3
    RETURNING
      id,
      transaction_reference,
      payment_id,
      user_id,
      transaction_type,
      amount,
      currency,
      source_account,
      destination_account,
      status,
      description,
      idempotency_key,
      created_at,
      updated_at
  `;

  const result = await pool.query(
    query,
    [
      status,
      transactionId,
      userId
    ]
  );

  return result.rows[0] || null;
}

module.exports = {
  findById,
  findByReference,
  findByIdempotencyKey,
  findByPaymentId,
  createTransaction,
  updateStatus
};
