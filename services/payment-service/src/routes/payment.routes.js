const express = require("express");

const paymentController =
  require("../controllers/payment.controller");

const {
  authenticate
} = require("../middleware/auth.middleware");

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
  paymentController.createPayment
);

router.get(
  "/:id",
  authenticate,
  paymentController.getPayment
);

router.get(
  "/reference/:reference",
  authenticate,
  paymentController
    .getPaymentByReference
);

router.patch(
  "/:id/status",
  authenticate,
  paymentController
    .updatePaymentStatus
);

module.exports = router;
