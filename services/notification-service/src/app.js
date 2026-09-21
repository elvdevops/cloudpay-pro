const express =
  require("express");

const helmet =
  require("helmet");

const cors =
  require("cors");

const {
  port,
  nodeEnv
} = require("./config/env");

const notificationRoutes =
  require(
    "./routes/notification.routes"
  );

const {
  errorHandler
} = require(
  "./middleware/error.middleware"
);


const app =
  express();


app.use(
  helmet()
);

app.use(
  cors()
);

app.use(
  express.json()
);


app.get(
  "/health",
  (req, res) => {
    res.status(200).json({
      status: "healthy",
      service:
        "notification-service",
      environment:
        nodeEnv
    });

app.get('/metrics', metricsHandler);
  }
);


app.use(
  "/api/v1/notifications",
  notificationRoutes
);


app.use(
  errorHandler
);


const { initConsumer } = require('./messaging/kafka.consumer');
const { metricsMiddleware, metricsHandler } = require('./middleware/metrics.middleware');
const { requestLogger } = require('./middleware/logger.middleware');

if (require.main === module) {
  initConsumer().then(() => {
    app.listen(port, () => {
      console.log(`Notification service running on port ${port}`);
    });
  }).catch((err) => {
    console.error('Startup error:', err);
    process.exit(1);
  });
}


module.exports = app;
