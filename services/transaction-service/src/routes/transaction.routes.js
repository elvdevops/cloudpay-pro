const express = require("express");

const transactionController =
  require(
    "../controllers/transaction.controller"
  );

const {
  authenticate
} = require(
  "../middleware/auth.middleware"
);

const {
  requireIdempotencyKey
} = require(
  "../middleware/idempotency.middleware"
);

const router = express.Router();

router.post(
  "/",
  authenticate,
  requireIdempotencyKey,
  transactionController
    .createTransaction
);

router.get(
  "/:id",
  authenticate,
  transactionController
    .getTransaction
);

router.get(
  "/reference/:reference",
  authenticate,
  transactionController
    .getTransactionByReference
);

router.get(
  "/payment/:paymentId",
  authenticate,
  transactionController
    .getTransactionsByPayment
);

router.patch(
  "/:id/status",
  authenticate,
  transactionController
    .updateTransactionStatus
);

module.exports = router;
