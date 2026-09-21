const transactionService =
  require("../services/transaction.service");

async function createTransaction(
  req,
  res,
  next
) {
  try {
    const {
      paymentId,
      transactionType,
      amount,
      currency,
      sourceAccount,
      destinationAccount,
      description
    } = req.body;

    if (
      !transactionType ||
      amount === undefined ||
      !currency
    ) {
      return res.status(400).json({
        error:
          "transactionType, amount and currency are required"
      });
    }

    const result =
      await transactionService
        .createTransaction({
          paymentId,
          userId: req.user.sub,
          transactionType:
            transactionType.toUpperCase(),
          amount: Number(amount),
          currency:
            currency.toUpperCase(),
          sourceAccount,
          destinationAccount,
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
            ? "Existing transaction returned"
            : "Transaction created successfully",
        transaction:
          result.transaction
      });
  } catch (error) {
    next(error);
  }
}

async function getTransaction(
  req,
  res,
  next
) {
  try {
    const transaction =
      await transactionService
        .getTransaction(
          req.params.id,
          req.user.sub
        );

    return res.status(200).json({
      transaction
    });
  } catch (error) {
    next(error);
  }
}

async function getTransactionByReference(
  req,
  res,
  next
) {
  try {
    const transaction =
      await transactionService
        .getTransactionByReference(
          req.params.reference,
          req.user.sub
        );

    return res.status(200).json({
      transaction
    });
  } catch (error) {
    next(error);
  }
}

async function getTransactionsByPayment(
  req,
  res,
  next
) {
  try {
    const transactions =
      await transactionService
        .getTransactionsByPayment(
          req.params.paymentId,
          req.user.sub
        );

    return res.status(200).json({
      transactions
    });
  } catch (error) {
    next(error);
  }
}

async function updateTransactionStatus(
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

    const transaction =
      await transactionService
        .updateTransactionStatus(
          req.params.id,
          status.toUpperCase(),
          req.user.sub
        );

    return res.status(200).json({
      message:
        "Transaction status updated successfully",
      transaction
    });
  } catch (error) {
    next(error);
  }
}

module.exports = {
  createTransaction,
  getTransaction,
  getTransactionByReference,
  getTransactionsByPayment,
  updateTransactionStatus
};
