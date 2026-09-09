require("dotenv").config();

const requiredEnv = [
  "JWT_SECRET",
  "AUTH_SERVICE_URL",
  "USER_SERVICE_URL"
];

for (const variable of requiredEnv) {
  if (!process.env[variable]) {
    throw new Error(
      `Missing required environment variable: ${variable}`
    );
  }
}

module.exports = {
  nodeEnv: process.env.NODE_ENV || "development",

  port: Number(process.env.PORT) || 3000,

  jwtSecret: process.env.JWT_SECRET,

  authServiceUrl: process.env.AUTH_SERVICE_URL,

  userServiceUrl: process.env.USER_SERVICE_URL
};
