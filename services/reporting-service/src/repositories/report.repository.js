const pool =
  require("../config/database");


async function getTransactionSummary({
  startDate,
  endDate
}) {
  const query = `
    SELECT
      COUNT(*)::INTEGER AS total_transactions,

      COUNT(*) FILTER (
        WHERE status = 'COMPLETED'
      )::INTEGER AS completed_transactions,

      COUNT(*) FILTER (
        WHERE status = 'FAILED'
      )::INTEGER AS failed_transactions,

      COUNT(*) FILTER (
        WHERE status = 'PENDING'
      )::INTEGER AS pending_transactions,

      COALESCE(
        SUM(amount) FILTER (
          WHERE status = 'COMPLETED'
        ),
        0
      ) AS total_amount

    FROM transactions

    WHERE created_at >= $1
      AND created_at < $2
  `;

  const result =
    await pool.query(
      query,
      [
        startDate,
        endDate
      ]
    );

  return result.rows[0];
}


async function getPaymentSummary({
  startDate,
  endDate
}) {
  const query = `
    SELECT
      COUNT(*)::INTEGER AS total_payments,

      COUNT(*) FILTER (
        WHERE status = 'SUCCESS'
      )::INTEGER AS successful_payments,

      COUNT(*) FILTER (
        WHERE status = 'FAILED'
      )::INTEGER AS failed_payments,

      COALESCE(
        SUM(amount) FILTER (
          WHERE status = 'SUCCESS'
        ),
        0
      ) AS successful_amount

    FROM payments

    WHERE created_at >= $1
      AND created_at < $2
  `;

  const result =
    await pool.query(
      query,
      [
        startDate,
        endDate
      ]
    );

  return result.rows[0];
}


async function getDailyTransactionReport({
  startDate,
  endDate
}) {
  const query = `
    SELECT
      DATE(created_at) AS date,

      COUNT(*)::INTEGER AS transaction_count,

      COALESCE(
        SUM(amount),
        0
      ) AS transaction_volume,

      COUNT(*) FILTER (
        WHERE status = 'COMPLETED'
      )::INTEGER AS successful_count,

      COUNT(*) FILTER (
        WHERE status = 'FAILED'
      )::INTEGER AS failed_count

    FROM transactions

    WHERE created_at >= $1
      AND created_at < $2

    GROUP BY DATE(created_at)

    ORDER BY DATE(created_at) ASC
  `;

  const result =
    await pool.query(
      query,
      [
        startDate,
        endDate
      ]
    );

  return result.rows;
}


async function getDailyPaymentReport({
  startDate,
  endDate
}) {
  const query = `
    SELECT
      DATE(created_at) AS date,

      COUNT(*)::INTEGER AS payment_count,

      COALESCE(
        SUM(amount),
        0
      ) AS payment_volume,

      COUNT(*) FILTER (
        WHERE status = 'SUCCESS'
      )::INTEGER AS successful_count,

      COUNT(*) FILTER (
        WHERE status = 'FAILED'
      )::INTEGER AS failed_count

    FROM payments

    WHERE created_at >= $1
      AND created_at < $2

    GROUP BY DATE(created_at)

    ORDER BY DATE(created_at) ASC
  `;

  const result =
    await pool.query(
      query,
      [
        startDate,
        endDate
      ]
    );

  return result.rows;
}


async function getFraudSummary({
  startDate,
  endDate
}) {
  const query = `
    SELECT
      COUNT(*)::INTEGER AS total_checks,

      COUNT(*) FILTER (
        WHERE decision = 'APPROVED'
      )::INTEGER AS approved,

      COUNT(*) FILTER (
        WHERE decision = 'REVIEW'
      )::INTEGER AS review,

      COUNT(*) FILTER (
        WHERE decision = 'BLOCKED'
      )::INTEGER AS blocked

    FROM fraud_assessments

    WHERE created_at >= $1
      AND created_at < $2
  `;

  const result =
    await pool.query(
      query,
      [
        startDate,
        endDate
      ]
    );

  return result.rows[0];
}


async function getRevenueSummary({
  startDate,
  endDate
}) {
  const query = `
    SELECT
      COALESCE(
        SUM(amount),
        0
      ) AS gross_revenue,

      COUNT(*)::INTEGER AS transaction_count

    FROM transactions

    WHERE status = 'COMPLETED'
      AND created_at >= $1
      AND created_at < $2
  `;

  const result =
    await pool.query(
      query,
      [
        startDate,
        endDate
      ]
    );

  return result.rows[0];
}


module.exports = {
  getTransactionSummary,
  getPaymentSummary,
  getDailyTransactionReport,
  getDailyPaymentReport,
  getFraudSummary,
  getRevenueSummary
};
