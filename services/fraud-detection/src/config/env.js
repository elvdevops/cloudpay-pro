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
    Number(process.env.PORT) || 3009,

  databaseUrl:
    process.env.DATABASE_URL,

  jwtSecret:
    process.env.JWT_SECRET,

  fraudReviewThreshold:
    Number(process.env.FRAUD_REVIEW_THRESHOLD) || 30,

  fraudHighRiskThreshold:
    Number(process.env.FRAUD_HIGH_RISK_THRESHOLD) || 60,

  fraudBlockThreshold:
    Number(process.env.FRAUD_BLOCK_THRESHOLD) || 80,

  maxTransactionAmount:
    Number(process.env.MAX_TRANSACTION_AMOUNT) || 1000000,

  maxDailyTransactionCount:
    Number(process.env.MAX_DAILY_TRANSACTION_COUNT) || 20
};
