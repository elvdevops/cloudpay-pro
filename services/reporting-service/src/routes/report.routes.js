'use strict';

const express = require('express');

const controller = require('../controllers/report.controller');

const { authenticate }  = require('../middleware/auth.middleware');
const { requireRole }   = require('../../../../shared/middleware/role');

const router = express.Router();

// All report endpoints require authentication AND admin role.
const adminOnly = [authenticate, requireRole('admin')];

router.get('/dashboard',             ...adminOnly, controller.getDashboard);
router.get('/transactions/summary',  ...adminOnly, controller.getTransactionSummary);
router.get('/transactions/daily',    ...adminOnly, controller.getDailyTransactions);
router.get('/payments/summary',      ...adminOnly, controller.getPaymentSummary);
router.get('/payments/daily',        ...adminOnly, controller.getDailyPayments);
router.get('/fraud/summary',         ...adminOnly, controller.getFraudSummary);
router.get('/revenue/summary',       ...adminOnly, controller.getRevenueSummary);

module.exports = router;
