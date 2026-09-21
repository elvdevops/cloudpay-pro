const express = require("express");

const authController =
  require("../controllers/auth.controller");

const {
  authenticate
} = require("../middleware/auth.middleware");

const {
  loginLimiter,
  registerLimiter
} = require("../middleware/rate-limit.middleware");

const router = express.Router();

router.post(
  "/register",
  registerLimiter,
  authController.register
);

router.post(
  "/login",
  loginLimiter,
  authController.login
);

router.get(
  "/me",
  authenticate,
  authController.me
);

module.exports = router;
