'use strict';

const rateLimit = require('express-rate-limit');
const { RedisStore } = require('rate-limit-redis');
const Redis = require('ioredis');
const { redisUrl } = require('../config/env');

let redisClient;
function getRedisClient() {
  if (!redisClient) {
    redisClient = new Redis(redisUrl, {
      enableOfflineQueue: false,
      maxRetriesPerRequest: 1,
      lazyConnect: true,
    });
    redisClient.on('error', (err) => {
      console.error('Rate-limit Redis error:', err.message);
    });
  }
  return redisClient;
}

function makeStore() {
  try {
    return new RedisStore({
      sendCommand: (...args) => getRedisClient().call(...args),
    });
  } catch {
    return undefined; // fall back to in-memory if Redis unavailable
  }
}

const loginLimiter = rateLimit({
  windowMs: 15 * 60 * 1000,
  max: 10,
  standardHeaders: 'draft-7',
  legacyHeaders: false,
  store: makeStore(),
  message: { error: 'Too many login attempts. Please try again in 15 minutes.' },
  skipSuccessfulRequests: true,
});

const registerLimiter = rateLimit({
  windowMs: 60 * 60 * 1000,
  max: 5,
  standardHeaders: 'draft-7',
  legacyHeaders: false,
  store: makeStore(),
  message: { error: 'Too many registration attempts. Please try again in 1 hour.' },
});

module.exports = { loginLimiter, registerLimiter };
