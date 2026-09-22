'use strict';
module.exports = {
  auth:    require('./middleware/auth'),
  error:   require('./middleware/error'),
  logger:  require('./middleware/logger'),
  metrics: require('./middleware/metrics'),
  role:    require('./middleware/role'),
};
