'use strict';

const { logger } = require('./logger');

/**
 * Global Express error handler (4-argument signature required by Express).
 *
 * - Logs the full error via pino (structured JSON, not console.error).
 * - Returns a generic "Internal server error" message for 500s to avoid
 *   leaking internal stack traces to clients.
 * - Returns the error message as-is for all other status codes.
 */
function errorHandler(error, req, res, next) { // eslint-disable-line no-unused-vars
  logger.error(
    { err: error, path: req.path, method: req.method },
    'Unhandled error',
  );

  const statusCode = error.statusCode || 500;

  return res.status(statusCode).json({
    error: statusCode === 500 ? 'Internal server error' : error.message,
  });
}

module.exports = { errorHandler };
