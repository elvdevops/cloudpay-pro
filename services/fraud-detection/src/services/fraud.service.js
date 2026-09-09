const repository =
  require(
    "../repositories/fraud.repository"
  );

const {
  fraudReviewThreshold,
  fraudHighRiskThreshold,
  fraudBlockThreshold,
  maxTransactionAmount,
  maxDailyTransactionCount
} = require("../config/env");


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


function validateTransaction(
  transaction
) {
  const requiredFields = [
    "transactionId",
    "userId",
    "amount",
    "currency"
  ];

  for (
    const field
    of requiredFields
  ) {
    if (
      transaction[field] ===
      undefined ||
      transaction[field] ===
      null ||
      transaction[field] === ""
    ) {
      throw createError(
        `${field} is required`,
        400
      );
    }
  }

  if (
    Number.isNaN(
      Number(transaction.amount)
    ) ||
    Number(transaction.amount) <= 0
  ) {
    throw createError(
      "Transaction amount must be greater than zero",
      400
    );
  }

  if (
    !/^[A-Z]{3}$/.test(
      transaction.currency
    )
  ) {
    throw createError(
      "Currency must be a valid 3-letter uppercase code",
      400
    );
  }
}


async function calculateRisk(
  transaction
) {
  const {
    userId,
    amount,
    currency,
    country,
    previousFraud,
    isNewDevice,
    ipReputation,
    velocity
  } = transaction;

  let riskScore = 0;

  const riskFactors = [];

  const numericAmount =
    Number(amount);


  /*
   * RULE 1
   *
   * Large transaction amount.
   */
  if (
    numericAmount >
    maxTransactionAmount
  ) {
    riskScore += 35;

    riskFactors.push({
      code:
        "LARGE_TRANSACTION",
      points: 35,
      description:
        "Transaction exceeds the configured maximum amount"
    });
  }


  /*
   * RULE 2
   *
   * New device.
   */
  if (
    isNewDevice === true
  ) {
    riskScore += 15;

    riskFactors.push({
      code:
        "NEW_DEVICE",
      points: 15,
      description:
        "Transaction originated from a new device"
    });
  }


  /*
   * RULE 3
   *
   * Suspicious IP reputation.
   */
  if (
    ipReputation ===
    "BAD"
  ) {
    riskScore += 30;

    riskFactors.push({
      code:
        "BAD_IP_REPUTATION",
      points: 30,
      description:
        "IP address has a suspicious reputation"
    });
  }


  /*
   * RULE 4
   *
   * Previous fraud history.
   */
  if (
    previousFraud === true
  ) {
    riskScore += 30;

    riskFactors.push({
      code:
        "PREVIOUS_FRAUD",
      points: 30,
      description:
        "User has previous fraud indicators"
    });
  }


  /*
   * RULE 5
   *
   * Transaction velocity.
   */
  const recentCount =
    await repository
      .countRecentUserTransactions(
        userId,
        24
      );

  if (
    recentCount >=
    maxDailyTransactionCount
  ) {
    riskScore += 25;

    riskFactors.push({
      code:
        "HIGH_VELOCITY",
      points: 25,
      description:
        "User has exceeded the configured transaction velocity"
    });
  }


  /*
   * RULE 6
   *
   * Explicit velocity signal.
   */
  if (
    velocity ===
    "HIGH"
  ) {
    riskScore += 20;

    riskFactors.push({
      code:
        "HIGH_TRANSACTION_VELOCITY",
      points: 20,
      description:
        "Transaction velocity is unusually high"
    });
  }


  /*
   * Keep score between
   * 0 and 100.
   */
  riskScore =
    Math.min(
      riskScore,
      100
    );


  let riskLevel;
  let decision;


  if (
    riskScore >=
    fraudBlockThreshold
  ) {
    riskLevel =
      "CRITICAL";

    decision =
      "BLOCK";
  } else if (
    riskScore >=
    fraudHighRiskThreshold
  ) {
    riskLevel =
      "HIGH";

    decision =
      "REVIEW";
  } else if (
    riskScore >=
    fraudReviewThreshold
  ) {
    riskLevel =
      "MEDIUM";

    decision =
      "REVIEW";
  } else {
    riskLevel =
      "LOW";

    decision =
      "ALLOW";
  }


  return {
    riskScore,
    riskLevel,
    decision,
    riskFactors,
    currency
  };
}


async function assessTransaction(
  transaction
) {
  validateTransaction(
    transaction
  );


  const existing =
    await repository
      .findByTransactionId(
        transaction.transactionId
      );


  if (existing) {
    return {
      assessment: existing,
      duplicate: true
    };
  }


  const risk =
    await calculateRisk(
      transaction
    );


  const assessment =
    await repository
      .createAssessment({
        transactionId:
          transaction.transactionId,

        userId:
          transaction.userId,

        amount:
          Number(
            transaction.amount
          ),

        currency:
          transaction.currency,

        riskScore:
          risk.riskScore,

        riskLevel:
          risk.riskLevel,

        decision:
          risk.decision,

        riskFactors:
          risk.riskFactors,

        metadata:
          transaction.metadata
      });


  return {
    assessment,
    duplicate: false
  };
}


async function getAssessment(
  transactionId
) {
  const assessment =
    await repository
      .findByTransactionId(
        transactionId
      );

  if (!assessment) {
    throw createError(
      "Fraud assessment not found",
      404
    );
  }

  return assessment;
}


async function getUserAssessments(
  userId,
  limit
) {
  const parsedLimit =
    Math.min(
      Number(limit) || 50,
      100
    );

  return repository
    .findUserAssessments(
      userId,
      parsedLimit
    );
}


module.exports = {
  assessTransaction,
  getAssessment,
  getUserAssessments,
  calculateRisk
};
