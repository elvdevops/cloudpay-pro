const { Pool } = require("pg");

const {
  databaseUrl,
  nodeEnv
} = require("./env");

const pool = new Pool({
  connectionString: databaseUrl,

  ssl:
    nodeEnv === "production"
      ? {
          rejectUnauthorized: process.env.SSL_REJECT_UNAUTHORIZED !== 'false'
        }
      : false
});

pool.on("error", (error) => {
  console.error(
    "Unexpected PostgreSQL error:",
    error
  );
});

module.exports = pool;
