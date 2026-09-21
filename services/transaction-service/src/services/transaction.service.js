const { v4: uuidv4 } =
  require("uuid");

const transactionRepository =
  require("../repositories/transaction.repository");
const { publishTransactionCreated } = require('../messaging/kafka.producer');

const ALLOWED_TYPES = [
  "PAYMENT",
  "TRANSFER",
  "DEPOSIT",
  "WITHDRAWAL",
  "REFUND",
  "REVERSAL"
];

const ALLOWED_CURRENCIES = [
  "NGN",
  "USD",
  "GBP",
  "EUR"
];

const ALLOWED_STATUSES = [
  "PENDING",
  "PROCESSING",
  "COMPLETED",
  "FAILED",
  "CANCELLED"
];

async function createTransaction({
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
  if (
    !Number.isFinite(amount) ||
    amount <= 0
  ) {
    const error = new Error(
      "Amount must be greater than zero"
    );

    error.statusCode = 400;

    throw error;
  }

  if (
    !ALLOWED_TYPES.includes(
      transactionType
    )
  ) {
    const error = new Error(
      "Unsupported transaction type"
    );

    error.statusCode = 400;

    throw error;
  }

  if (
    !ALLOWED_CURRENCIES.includes(
      currency
    )
  ) {
    const error = new Error(
      "Unsupported currency"
    );

    error.statusCode = 400;

    throw error;
  }

  if (
    transactionType === "TRANSFER" &&
    (
      !sourceAccount ||
      !destinationAccount
    )
  ) {
    const error = new Error(
      "Source and destination accounts are required for transfers"
    );

    error.statusCode = 400;

    throw error;
  }

  if (
    sourceAccount &&
    destinationAccount &&
    sourceAccount === destinationAccount
  ) {
    const error = new Error(
      "Source and destination accounts cannot be the same"
    );

    error.statusCode = 400;

    throw error;
  }

  const existingTransaction =
    await transactionRepository
      .findByIdempotencyKey(
        userId,
        idempotencyKey
      );

  if (existingTransaction) {
    return {
      transaction:
        existingTransaction,
      duplicate: true
    };
  }

  const transactionReference =
    `TX-${Date.now()}-${uuidv4()
      .split("-")[0]
      .toUpperCase()}`;

  const transaction =
    await transactionRepository
      .createTransaction({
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
      });

  publishTransactionCreated(transaction).catch(err => console.error('[transaction-service] Kafka publish error:', err.message));

  return {
    transaction,
    duplicate: false
  };
}

async function getTransaction(
  transactionId,
  userId
) {
  const transaction =
    await transactionRepository
      .findById(transactionId);

  if (!transaction) {
    const error = new Error(
      "Transaction not found"
    );

    error.statusCode = 404;

    throw error;
  }

  if (
    transaction.user_id !== userId
  ) {
    const error = new Error(
      "Transaction not found"
    );

    error.statusCode = 404;

    throw error;
  }

  return transaction;
}

async function getTransactionByReference(
  transactionReference,
  userId
) {
  const transaction =
    await transactionRepository
      .findByReference(
        transactionReference
      );

  if (!transaction) {
    const error = new Error(
      "Transaction not found"
    );

    error.statusCode = 404;

    throw error;
  }

  if (
    transaction.user_id !== userId
  ) {
    const error = new Error(
      "Transaction not found"
    );

    error.statusCode = 404;

    throw error;
  }

  return transaction;
}

async function getTransactionsByPayment(
  paymentId,
  userId
) {
  return transactionRepository
    .findByPaymentId(
      paymentId,
      userId
    );
}

async function updateTransactionStatus(
  transactionId,
  status,
  userId
) {
  if (
    !ALLOWED_STATUSES.includes(
      status
    )
  ) {
    const error = new Error(
      "Invalid transaction status"
    );

    error.statusCode = 400;

    throw error;
  }

  const transaction =
    await transactionRepository
      .updateStatus(
        transactionId,
        status,
        userId
      );

  if (!transaction) {
    const error = new Error(
      "Transaction not found"
    );

    error.statusCode = 404;

    throw error;
  }

  return transaction;
}

module.exports = {
  createTransaction,
  getTransaction,
  getTransactionByReference,
  getTransactionsByPayment,
  updateTransactionStatus
};
