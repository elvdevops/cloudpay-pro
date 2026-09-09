const express = require("express");
const helmet = require("helmet");
const cors = require("cors");

const {
  port,
  nodeEnv
} = require("./config/env");

const paymentRoutes =
  require("./routes/payment.routes");

const {
  errorHandler
} = require("./middleware/error.middleware");

const app = express();

app.use(helmet());
app.use(cors());
app.use(express.json());

app.get("/health", (req, res) => {
  res.status(200).json({
    status: "healthy",
    service: "payment-service",
    environment: nodeEnv
  });
});

app.use(
  "/api/v1/payments",
  paymentRoutes
);

app.use(errorHandler);

if (require.main === module) {
  app.listen(port, () => {
    console.log(
      `Payment service running on port ${port}`
    );
  });
}

module.exports = app;
