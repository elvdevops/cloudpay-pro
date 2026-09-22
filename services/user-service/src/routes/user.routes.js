'use strict';

const express = require('express');

const userController = require('../controllers/user.controller');

const { authenticate } = require('../middleware/auth.middleware');
const { requireRole }  = require('../../../../shared/middleware/role');

const router = express.Router();

// Any authenticated user can read/update their own profile
router.get('/me',  authenticate, userController.getProfile);
router.patch('/me', authenticate, userController.updateProfile);

// KYC status changes are admin-only — self-service KYC is a compliance violation
router.patch('/me/kyc', authenticate, requireRole('admin'), userController.updateKycStatus);

module.exports = router;
