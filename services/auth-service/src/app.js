const express = require("express");
const helmet = require("helmet");
const cors = require("cors");

const { port, nodeEnv } = require("./config/env");

const authRoutes =
  require("./routes/auth.routes");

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
    service: "auth-service",
    environment: nodeEnv
  });
});

app.use(
  "/api/v1/auth",
  authRoutes
);

app.use(errorHandler);

if (require.main === module) {
  app.listen(port, () => {
    console.log(
      `Auth service running on port ${port}`
    );
  });
}

module.exports = app;
