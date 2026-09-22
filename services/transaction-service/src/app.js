'use strict';

const express = require('express');
const helmet  = require('helmet');
const cors    = require('cors');
const compression = require('compression');

const { port, nodeEnv } = require('./config/env');

const transactionRoutes = require('./routes/transaction.routes');

const { initProducer }                      = require('./messaging/kafka.producer');
const { errorHandler }                      = require('./middleware/error.middleware');
const { metricsMiddleware, metricsHandler } = require('./middleware/metrics.middleware');
const { requestLogger }                     = require('./middleware/logger.middleware');

const app = express();

app.use(helmet());
app.use(requestLogger);
app.use(metricsMiddleware);
app.use(cors());
app.use(compression());
app.use(express.json());

app.get('/health', (req, res) => {
  res.status(200).json({
    status:      'healthy',
    service:     'transaction-service',
    environment: nodeEnv,
  });
});

app.get('/metrics', metricsHandler);

app.use('/api/v1/transactions', transactionRoutes);

app.use(errorHandler);

if (require.main === module) {
  initProducer()
    .then(() => {
      app.listen(port, () => {
        console.log(`Transaction service running on port ${port}`);
      });
    })
    .catch((err) => {
      console.error('Startup error:', err);
      process.exit(1);
    });
}

module.exports = app;
