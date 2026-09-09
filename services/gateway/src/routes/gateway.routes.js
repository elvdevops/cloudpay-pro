const express = require("express");

const gatewayController =
  require("../controllers/gateway.controller");

const {
  authenticate
} = require("../middleware/auth.middleware");

const router = express.Router();

router.get(
  "/status",
  gatewayController.getStatus
);

router.get(
  "/services",
  authenticate,
  gatewayController.getServices
);

module.exports = router;
