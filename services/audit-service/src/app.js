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

const auditRoutes =
  require(
    "./routes/audit.routes"
  );

const {
  errorHandler
} = require(
const { metricsMiddleware, metricsHandler } = require('./middleware/metrics.middleware');
const { requestLogger } = require('./middleware/logger.middleware');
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
      status:
        "healthy",

      service:
        "audit-service",

      environment:
        nodeEnv
    });

app.get('/metrics', metricsHandler);
  }
);


app.use(
  "/api/v1/audit",
  auditRoutes
);


app.use(
  errorHandler
);


if (
  require.main === module
) {
  app.listen(
    port,
    () => {
      console.log(
        `Audit service running on port ${port}`
      );
    }
  );
}


module.exports = app;
