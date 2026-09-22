'use strict';

const client = require('prom-client');

/**
 * Metrics middleware factory.
 *
 * Creates an isolated prom-client Registry per service so that metric names
 * do not collide when multiple services are tested in the same Jest worker.
 *
 * Call ONCE at service startup:
 *   const { metricsMiddleware, metricsHandler } =
 *     require('@generapay/shared/middleware/metrics').create('payment_service');
 *
 * @param {string} servicePrefix  Snake-case service name, e.g. 'payment_service'.
 * @returns {{ metricsMiddleware: Function, metricsHandler: Function }}
 */
function create(servicePrefix) {
  const register = new client.Registry();

  client.collectDefaultMetrics({ register, prefix: `${servicePrefix}_` });

  const httpRequestDuration = new client.Histogram({
    registers: [register],
    name: `${servicePrefix}_http_request_duration_seconds`,
    help: 'HTTP request duration in seconds',
    labelNames: ['method', 'route', 'status_code'],
    buckets: [0.005, 0.01, 0.025, 0.05, 0.1, 0.25, 0.5, 1, 2.5, 5],
  });

  const httpRequestTotal = new client.Counter({
    registers: [register],
    name: `${servicePrefix}_http_requests_total`,
    help: 'Total HTTP requests',
    labelNames: ['method', 'route', 'status_code'],
  });

  function metricsMiddleware(req, res, next) {
    const end = httpRequestDuration.startTimer();
    res.on('finish', () => {
      const route = req.route ? req.route.path : req.path;
      const labels = { method: req.method, route, status_code: res.statusCode };
      end(labels);
      httpRequestTotal.inc(labels);
    });
    next();
  }

  async function metricsHandler(req, res) {
    res.set('Content-Type', register.contentType);
    res.end(await register.metrics());
  }

  return { metricsMiddleware, metricsHandler };
}

module.exports = { create };
