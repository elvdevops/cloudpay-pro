const express =
  require("express");

const controller =
  require(
    "../controllers/report.controller"
  );

const {
  authenticate
} = require(
  "../middleware/auth.middleware"
);


const router =
  express.Router();


router.get(
  "/dashboard",
  authenticate,
  controller.getDashboard
);


router.get(
  "/transactions/summary",
  authenticate,
  controller.getTransactionSummary
);


router.get(
  "/transactions/daily",
  authenticate,
  controller.getDailyTransactions
);


router.get(
  "/payments/summary",
  authenticate,
  controller.getPaymentSummary
);


router.get(
  "/payments/daily",
  authenticate,
  controller.getDailyPayments
);


router.get(
  "/fraud/summary",
  authenticate,
  controller.getFraudSummary
);


router.get(
  "/revenue/summary",
  authenticate,
  controller.getRevenueSummary
);


module.exports = router;
