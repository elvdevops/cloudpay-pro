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
    Number(process.env.PORT) || 3006,

  databaseUrl:
    process.env.DATABASE_URL,

  jwtSecret:
    process.env.JWT_SECRET,

  emailProvider:
    process.env.EMAIL_PROVIDER || "console",

  smsProvider:
    process.env.SMS_PROVIDER || "console",

  pushProvider:
    process.env.PUSH_PROVIDER || "console"
};
