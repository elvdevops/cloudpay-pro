const pool =
  require("../config/database");


async function createAssessment({
  transactionId,
  userId,
  amount,
  currency,
  riskScore,
  riskLevel,
  decision,
  riskFactors,
  metadata
}) {
  const query = `
    INSERT INTO fraud_assessments (
      transaction_id,
      user_id,
      amount,
      currency,
      risk_score,
      risk_level,
      decision,
      risk_factors,
      metadata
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
      $9
    )
    RETURNING *
  `;

  const result =
    await pool.query(
      query,
      [
        transactionId,
        userId,
        amount,
        currency,
        riskScore,
        riskLevel,
        decision,
        JSON.stringify(riskFactors),
        metadata
          ? JSON.stringify(metadata)
          : null
      ]
    );

  return result.rows[0];
}


async function findByTransactionId(
  transactionId
) {
  const query = `
    SELECT *
    FROM fraud_assessments
    WHERE transaction_id = $1
    ORDER BY created_at DESC
    LIMIT 1
  `;

  const result =
    await pool.query(
      query,
      [transactionId]
    );

  return result.rows[0] || null;
}


async function findUserAssessments(
  userId,
  limit = 50
) {
  const query = `
    SELECT *
    FROM fraud_assessments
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


async function countRecentUserTransactions(
  userId,
  hours = 24
) {
  const query = `
    SELECT COUNT(*)::INTEGER AS count
    FROM fraud_assessments
    WHERE
      user_id = $1
      AND created_at >= NOW() - ($2 * INTERVAL '1 hour')
  `;

  const result =
    await pool.query(
      query,
      [
        userId,
        hours
      ]
    );

  return result.rows[0].count;
}


module.exports = {
  createAssessment,
  findByTransactionId,
  findUserAssessments,
  countRecentUserTransactions
};
