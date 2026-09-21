require("dotenv").config();

const requiredEnv = [
  "DATABASE_URL",
  "JWT_SECRET"
];

for (const variable of requiredEnv) {
  if (!process.env[variable]) {
    throw new Error(`Missing required environment variable: ${variable}`);
  }
}

module.exports = {
  nodeEnv: process.env.NODE_ENV || "development",
  port: Number(process.env.PORT) || 3001,

  databaseUrl: process.env.DATABASE_URL,

  jwtSecret: process.env.JWT_SECRET,
  jwtExpiresIn: process.env.JWT_EXPIRES_IN || "15m",

  bcryptRounds: Number(process.env.BCRYPT_ROUNDS) || 12,

  redisUrl: process.env.REDIS_URL || 'redis://localhost:6379',
};
