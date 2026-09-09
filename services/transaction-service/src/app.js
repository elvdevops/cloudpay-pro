const express = require("express");
const helmet = require("helmet");
const cors = require("cors");

const {
  port,
  nodeEnv
} = require("./config/env");

const transactionRoutes =
  require("./routes/transaction.routes");

const {
  errorHandler
} = require(
  "./middleware/error.middleware"
);

const app = express();

app.use(helmet());
app.use(cors());
app.use(express.json());

app.get("/health", (req, res) => {
  res.status(200).json({
    status: "healthy",
    service: "transaction-service",
    environment: nodeEnv
  });
});

app.use(
  "/api/v1/transactions",
  transactionRoutes
);

app.use(errorHandler);

if (require.main === module) {
  app.listen(port, () => {
    console.log(
      `Transaction service running on port ${port}`
    );
  });
}

module.exports = app;
