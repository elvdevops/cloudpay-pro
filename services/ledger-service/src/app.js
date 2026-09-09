const express =
  require("express");

const helmet =
  require("helmet");

const cors =
  require("cors");

const {
  port,
  nodeEnv
} = require(
  "./config/env"
);

const ledgerRoutes =
  require(
    "./routes/ledger.routes"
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
        "ledger-service",
      environment:
        nodeEnv
    });
  }
);


app.use(
  "/api/v1/ledger",
  ledgerRoutes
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
        `Ledger service running on port ${port}`
      );
    }
  );
}


module.exports = app;
