const express = require("express");

const userController =
  require("../controllers/user.controller");

const {
  authenticate
} = require("../middleware/auth.middleware");

const router = express.Router();

router.get(
  "/me",
  authenticate,
  userController.getProfile
);

router.patch(
  "/me",
  authenticate,
  userController.updateProfile
);

router.patch(
  "/me/kyc",
  authenticate,
  userController.updateKycStatus
);

module.exports = router;
