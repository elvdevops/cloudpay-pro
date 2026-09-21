const { v4: uuidv4 } =
  require("uuid");

const paymentRepository =
  require("../repositories/payment.repository");
const { publishPaymentCreated } = require('../messaging/kafka.producer');

const ALLOWED_CURRENCIES = [
  "NGN",
  "USD",
  "GBP",
  "EUR"
];

const ALLOWED_PAYMENT_METHODS = [
  "card",
  "bank_transfer",
  "wallet"
];

const ALLOWED_STATUSES = [
  "PENDING",
  "PROCESSING",
  "COMPLETED",
  "FAILED",
  "CANCELLED"
];

async function createPayment({
  userId,
  amount,
  currency,
  paymentMethod,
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
    !ALLOWED_PAYMENT_METHODS.includes(
      paymentMethod
    )
  ) {
    const error = new Error(
      "Unsupported payment method"
    );

    error.statusCode = 400;

    throw error;
  }

  const existingPayment =
    await paymentRepository
      .findByIdempotencyKey(
        userId,
        idempotencyKey
      );

  if (existingPayment) {
    return {
      payment: existingPayment,
      duplicate: true
    };
  }

  const paymentReference =
    `CP-${Date.now()}-${uuidv4()
      .split("-")[0]
      .toUpperCase()}`;

  const payment =
    await paymentRepository
      .createPayment({
        paymentReference,
        userId,
        amount,
        currency,
        paymentMethod,
        description,
        idempotencyKey
      });

  // Fire-and-forget — don't let Kafka failure block payment creation
  publishPaymentCreated(payment).catch(err => console.error('[payment-service] Kafka publish error:', err.message));

  return {
    payment,
    duplicate: false
  };
}

async function getPayment(
  paymentId,
  userId
) {
  const payment =
    await paymentRepository
      .findById(paymentId);

  if (!payment) {
    const error = new Error(
      "Payment not found"
    );

    error.statusCode = 404;

    throw error;
  }

  if (
    payment.user_id !== userId
  ) {
    const error = new Error(
      "Payment not found"
    );

    error.statusCode = 404;

    throw error;
  }

  return payment;
}

async function getPaymentByReference(
  paymentReference,
  userId
) {
  const payment =
    await paymentRepository
      .findByReference(
        paymentReference
      );

  if (!payment) {
    const error = new Error(
      "Payment not found"
    );

    error.statusCode = 404;

    throw error;
  }

  if (
    payment.user_id !== userId
  ) {
    const error = new Error(
      "Payment not found"
    );

    error.statusCode = 404;

    throw error;
  }

  return payment;
}

async function updatePaymentStatus(
  paymentId,
  status,
  userId
) {
  if (
    !ALLOWED_STATUSES.includes(
      status
    )
  ) {
    const error = new Error(
      "Invalid payment status"
    );

    error.statusCode = 400;

    throw error;
  }

  const payment =
    await paymentRepository
      .updateStatus(
        paymentId,
        status,
        userId
      );

  if (!payment) {
    const error = new Error(
      "Payment not found"
    );

    error.statusCode = 404;

    throw error;
  }

  return payment;
}

module.exports = {
  createPayment,
  getPayment,
  getPaymentByReference,
  updatePaymentStatus
};
