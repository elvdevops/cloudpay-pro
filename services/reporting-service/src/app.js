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

const reportRoutes =
  require(
    "./routes/report.routes"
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
        "reporting-service",

      environment:
        nodeEnv
    });

app.get('/metrics', metricsHandler);
  }
);


app.use(
  "/api/v1/reports",
  reportRoutes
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
        `Reporting service running on port ${port}`
      );
    }
  );
}


module.exports = app;
