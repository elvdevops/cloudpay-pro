const paymentService =
  require("../services/payment.service");

async function createPayment(
  req,
  res,
  next
) {
  try {
    const {
      amount,
      currency,
      paymentMethod,
      description
    } = req.body;

    if (
      amount === undefined ||
      !currency ||
      !paymentMethod
    ) {
      return res.status(400).json({
        error:
          "amount, currency and paymentMethod are required"
      });
    }

    const result =
      await paymentService.createPayment({
        userId: req.user.sub,
        amount: Number(amount),
        currency:
          currency.toUpperCase(),
        paymentMethod,
        description,
        idempotencyKey:
          req.idempotencyKey
      });

    return res
      .status(
        result.duplicate
          ? 200
          : 201
      )
      .json({
        message:
          result.duplicate
            ? "Existing payment returned"
            : "Payment created successfully",
        payment:
          result.payment
      });
  } catch (error) {
    next(error);
  }
}

async function getPayment(
  req,
  res,
  next
) {
  try {
    const payment =
      await paymentService.getPayment(
        req.params.id,
        req.user.sub
      );

    return res.status(200).json({
      payment
    });
  } catch (error) {
    next(error);
  }
}

async function getPaymentByReference(
  req,
  res,
  next
) {
  try {
    const payment =
      await paymentService
        .getPaymentByReference(
          req.params.reference,
          req.user.sub
        );

    return res.status(200).json({
      payment
    });
  } catch (error) {
    next(error);
  }
}

async function updatePaymentStatus(
  req,
  res,
  next
) {
  try {
    const {
      status
    } = req.body;

    if (!status) {
      return res.status(400).json({
        error:
          "status is required"
      });
    }

    const payment =
      await paymentService
        .updatePaymentStatus(
          req.params.id,
          status,
          req.user.sub
        );

    return res.status(200).json({
      message:
        "Payment status updated successfully",
      payment
    });
  } catch (error) {
    next(error);
  }
}

module.exports = {
  createPayment,
  getPayment,
  getPaymentByReference,
  updatePaymentStatus
};
