'use strict';

require('dotenv').config();

const requiredEnv = [
  'JWT_SECRET',
  'AUTH_SERVICE_URL',
  'USER_SERVICE_URL',
  'PAYMENT_SERVICE_URL',
  'TRANSACTION_SERVICE_URL',
  'LEDGER_SERVICE_URL',
  'NOTIFICATION_SERVICE_URL',
  'REPORTING_SERVICE_URL',
  'FRAUD_SERVICE_URL',
  'AUDIT_SERVICE_URL',
];

for (const variable of requiredEnv) {
  if (!process.env[variable]) {
    throw new Error(`Missing required environment variable: ${variable}`);
  }
}

module.exports = {
  nodeEnv:               process.env.NODE_ENV || 'development',
  port:                  Number(process.env.PORT) || 3000,
  jwtSecret:             process.env.JWT_SECRET,
  // Comma-separated list of allowed CORS origins; empty = allow all (dev only)
  allowedOrigins:        (process.env.ALLOWED_ORIGINS || '')
    .split(',')
    .map((o) => o.trim())
    .filter(Boolean),
  authServiceUrl:        process.env.AUTH_SERVICE_URL,
  userServiceUrl:        process.env.USER_SERVICE_URL,
  paymentServiceUrl:     process.env.PAYMENT_SERVICE_URL,
  transactionServiceUrl: process.env.TRANSACTION_SERVICE_URL,
  ledgerServiceUrl:      process.env.LEDGER_SERVICE_URL,
  notificationServiceUrl:process.env.NOTIFICATION_SERVICE_URL,
  reportingServiceUrl:   process.env.REPORTING_SERVICE_URL,
  fraudServiceUrl:       process.env.FRAUD_SERVICE_URL,
  auditServiceUrl:       process.env.AUDIT_SERVICE_URL,
};
