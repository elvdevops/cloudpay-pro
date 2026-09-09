require("dotenv").config();

const requiredEnv = [
  "DATABASE_URL",
  "JWT_SECRET"
];

for (const variable of requiredEnv) {
  if (!process.env[variable]) {
    throw new Error(
      `Missing required environment variable: ${variable}`
    );
  }
}

module.exports = {
  nodeEnv:
    process.env.NODE_ENV || "development",

  port:
    Number(process.env.PORT) || 3010,

  databaseUrl:
    process.env.DATABASE_URL,

  jwtSecret:
    process.env.JWT_SECRET,

  auditRetentionDays:
    Number(
      process.env.AUDIT_RETENTION_DAYS
    ) || 2555
};
