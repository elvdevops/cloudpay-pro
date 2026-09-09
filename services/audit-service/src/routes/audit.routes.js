const express =
  require("express");

const controller =
  require(
    "../controllers/audit.controller"
  );

const {
  authenticate
} = require(
  "../middleware/auth.middleware"
);


const router =
  express.Router();


router.post(
  "/",
  authenticate,
  controller.createAuditEvent
);


router.get(
  "/search/resource",
  authenticate,
  controller.getResourceAudit
);


router.get(
  "/search/actor",
  authenticate,
  controller.getActorAudit
);


router.get(
  "/search/service",
  authenticate,
  controller.getServiceAudit
);


router.get(
  "/:id",
  authenticate,
  controller.getAuditById
);


module.exports = router;