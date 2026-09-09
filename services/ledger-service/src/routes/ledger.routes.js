const express =
  require("express");

const controller =
  require(
    "../controllers/ledger.controller"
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

const router =
  express.Router();


router.post(
  "/accounts",
  authenticate,
  controller.createAccount
);


router.get(
  "/accounts/:id",
  authenticate,
  controller.getAccount
);


router.get(
  "/accounts/number/:accountNumber",
  authenticate,
  controller.getAccountByNumber
);


router.get(
  "/accounts/:id/entries",
  authenticate,
  controller.getAccountEntries
);


router.post(
  "/transactions",
  authenticate,
  requireIdempotencyKey,
  controller.postJournalEntry
);


router.get(
  "/transactions/:id",
  authenticate,
  controller.getTransaction
);


router.get(
  "/transactions/reference/:reference",
  authenticate,
  controller.getTransactionByReference
);


module.exports = router;
