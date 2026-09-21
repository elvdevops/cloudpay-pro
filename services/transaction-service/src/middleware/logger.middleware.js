'use strict';

const pino = require('pino');

const logger = pino({
  level: process.env.LOG_LEVEL || 'info',
  transport: process.env.NODE_ENV !== 'production'
    ? { target: 'pino-pretty', options: { colorize: true } }
    : undefined,
  redact: {
    paths: [
      'req.headers.authorization',
      'req.headers.cookie',
      'body.password',
      'body.token',
    ],
    censor: '[REDACTED]',
  },
});

function requestLogger(req, res, next) {
  const start = Date.now();
  res.on('finish', () => {
    const duration = Date.now() - start;
    logger.info({
      req: {
        method:  req.method,
        url:     req.url,
        headers: req.headers,
      },
      res: {
        statusCode: res.statusCode,
      },
      responseTime: duration,
    }, `${req.method} ${req.url} ${res.statusCode} ${duration}ms`);
  });
  next();
}

module.exports = { logger, requestLogger };
