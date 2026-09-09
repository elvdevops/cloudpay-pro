const express = require("express");
const helmet = require("helmet");
const cors = require("cors");

const {
  port,
  nodeEnv,
  authServiceUrl,
  userServiceUrl
} = require("./config/env");

const {
  createProxyMiddleware
} = require("http-proxy-middleware");

const gatewayRoutes =
  require("./routes/gateway.routes");

const {
  errorHandler
} = require("./middleware/error.middleware");

const {
  authenticate
} = require("./middleware/auth.middleware");

const app = express();

app.use(helmet());
app.use(cors());

app.use(express.json());

app.get("/health", (req, res) => {
  res.status(200).json({
    status: "healthy",
    service: "api-gateway",
    environment: nodeEnv
  });
});

app.use(
  "/api/v1/gateway",
  gatewayRoutes
);

app.use(
  "/api/v1/auth",
  createProxyMiddleware({
    target: authServiceUrl,
    changeOrigin: true,
    pathRewrite: {
      "^/api/v1/auth": "/api/v1/auth"
    }
  })
);

app.use(
  "/api/v1/users",
  authenticate,
  createProxyMiddleware({
    target: userServiceUrl,
    changeOrigin: true,
    pathRewrite: {
      "^/api/v1/users": "/api/v1/users"
    }
  })
);

app.use(errorHandler);

if (require.main === module) {
  app.listen(port, () => {
    console.log(
      `API Gateway running on port ${port}`
    );
  });
}

module.exports = app;
