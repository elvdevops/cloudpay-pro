const express =
  require("express");

const controller =
  require(
    "../controllers/notification.controller"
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
  "/",
  authenticate,
  requireIdempotencyKey,
  controller.sendNotification
);


router.get(
  "/",
  authenticate,
  controller.getUserNotifications
);


router.get(
  "/:id",
  authenticate,
  controller.getNotification
);


module.exports = router;
