'use strict';
// Canonical implementation lives in shared/middleware/metrics.js
// The factory is called with this service's prefix to create isolated metrics.
module.exports = require('../../../../shared/middleware/metrics').create('notification_service');
