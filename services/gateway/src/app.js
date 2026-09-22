'use strict';

const express   = require('express');
const helmet    = require('helmet');
const cors      = require('cors');
const compression = require('compression');
const rateLimit = require('express-rate-limit');
const { createProxyMiddleware } = require('http-proxy-middleware');

const {
  port,
  nodeEnv,
  allowedOrigins,
  authServiceUrl,
  userServiceUrl,
  paymentServiceUrl,
  transactionServiceUrl,
  ledgerServiceUrl,
  notificationServiceUrl,
  reportingServiceUrl,
  fraudServiceUrl,
  auditServiceUrl,
} = require('./config/env');

const gatewayRoutes = require('./routes/gateway.routes');
const { errorHandler }                      = require('./middleware/error.middleware');
const { authenticate }                       = require('./middleware/auth.middleware');
const { metricsMiddleware, metricsHandler } = require('./middleware/metrics.middleware');
const { requestLogger }                     = require('./middleware/logger.middleware');

const app = express();

// ── Security & observability ─────────────────────────────────
app.use(helmet());
app.use(requestLogger);
app.use(metricsMiddleware);

// CORS — restrict to configured origins in production
const corsOptions = allowedOrigins.length
  ? { origin: allowedOrigins, credentials: true }
  : {}; // allow all in dev when ALLOWED_ORIGINS is unset
app.use(cors(corsOptions));

// Global rate limit — 200 req / 15 min per IP
app.use(
  rateLimit({
    windowMs: 15 * 60 * 1000,
    max: 200,
    standardHeaders: 'draft-7',
    legacyHeaders: false,
    message: { error: 'Too many requests. Please try again later.' },
  }),
);

app.use(compression());
app.use(express.json());

// ── Health ────────────────────────────────────────────────────
app.get('/health', (req, res) => {
  res.status(200).json({
    status:      'healthy',
    service:     'api-gateway',
    environment: nodeEnv,
    upstreams: {
      auth:          authServiceUrl,
      users:         userServiceUrl,
      payments:      paymentServiceUrl,
      transactions:  transactionServiceUrl,
      ledger:        ledgerServiceUrl,
      notifications: notificationServiceUrl,
      reports:       reportingServiceUrl,
      fraud:         fraudServiceUrl,
      audit:         auditServiceUrl,
    },
  });
});

app.get('/metrics', metricsHandler);

// ── Internal gateway routes ───────────────────────────────────
app.use('/api/v1/gateway', gatewayRoutes);

// ── Public routes (no auth required) ─────────────────────────
app.use(
  '/api/v1/auth',
  createProxyMiddleware({
    target:      authServiceUrl,
    changeOrigin: true,
    pathRewrite: { '^/api/v1/auth': '/api/v1/auth' },
    on: {
      error: (err, req, res) => {
        console.error('[gateway] auth-service proxy error:', err.message);
        res.status(502).json({ error: 'Auth service unavailable' });
      },
    },
  }),
);

// ── Protected routes (JWT required) ──────────────────────────
app.use('/api/v1/users',         authenticate, createProxyMiddleware({ target: userServiceUrl,         changeOrigin: true, pathRewrite: { '^/api/v1/users': '/api/v1/users' },                 on: { error: proxyError('user-service') } }));
app.use('/api/v1/payments',      authenticate, createProxyMiddleware({ target: paymentServiceUrl,      changeOrigin: true, pathRewrite: { '^/api/v1/payments': '/api/v1/payments' },           on: { error: proxyError('payment-service') } }));
app.use('/api/v1/transactions',  authenticate, createProxyMiddleware({ target: transactionServiceUrl,  changeOrigin: true, pathRewrite: { '^/api/v1/transactions': '/api/v1/transactions' },   on: { error: proxyError('transaction-service') } }));
app.use('/api/v1/ledger',        authenticate, createProxyMiddleware({ target: ledgerServiceUrl,        changeOrigin: true, pathRewrite: { '^/api/v1/ledger': '/api/v1/ledger' },               on: { error: proxyError('ledger-service') } }));
app.use('/api/v1/notifications', authenticate, createProxyMiddleware({ target: notificationServiceUrl, changeOrigin: true, pathRewrite: { '^/api/v1/notifications': '/api/v1/notifications' }, on: { error: proxyError('notification-service') } }));
app.use('/api/v1/reports',       authenticate, createProxyMiddleware({ target: reportingServiceUrl,    changeOrigin: true, pathRewrite: { '^/api/v1/reports': '/api/v1/reports' },             on: { error: proxyError('reporting-service') } }));
app.use('/api/v1/fraud',         authenticate, createProxyMiddleware({ target: fraudServiceUrl,         changeOrigin: true, pathRewrite: { '^/api/v1/fraud': '/api/v1/fraud' },                 on: { error: proxyError('fraud-detection') } }));
app.use('/api/v1/audit',         authenticate, createProxyMiddleware({ target: auditServiceUrl,         changeOrigin: true, pathRewrite: { '^/api/v1/audit': '/api/v1/audit' },                 on: { error: proxyError('audit-service') } }));

app.use(errorHandler);

// ── Helpers ───────────────────────────────────────────────────
function proxyError(serviceName) {
  return (err, req, res) => {
    console.error(`[gateway] ${serviceName} proxy error:`, err.message);
    res.status(502).json({ error: `${serviceName} unavailable` });
  };
}

if (require.main === module) {
  app.listen(port, () => {
    console.log(`API Gateway running on port ${port} [${nodeEnv}]`);
  });
}

module.exports = app;
