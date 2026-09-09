const express =
  require("express");

const controller =
  require(
    "../controllers/fraud.controller"
  );

const {
  authenticate
} = require(
  "../middleware/auth.middleware"
);


const router =
  express.Router();


router.post(
  "/assess",
  authenticate,
  controller.assessTransaction
);


router.get(
  "/transaction/:transactionId",
  authenticate,
  controller.getAssessment
);


router.get(
  "/history",
  authenticate,
  controller.getUserAssessments
);


module.exports = router;
