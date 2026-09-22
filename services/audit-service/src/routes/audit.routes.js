'use strict';

const express = require('express');

const controller = require('../controllers/audit.controller');

const { authenticate } = require('../middleware/auth.middleware');
const { requireRole }  = require('../../../../shared/middleware/role');

const router = express.Router();

// Write: any authenticated service/user may create audit events
router.post('/', authenticate, controller.createAuditEvent);

// Reads: restricted to admin — audit logs contain sensitive operational data
router.get('/search/resource', authenticate, requireRole('admin'), controller.getResourceAudit);
router.get('/search/actor',    authenticate, requireRole('admin'), controller.getActorAudit);
router.get('/search/service',  authenticate, requireRole('admin'), controller.getServiceAudit);
router.get('/:id',             authenticate, requireRole('admin'), controller.getAuditById);

module.exports = router;
