const bcrypt = require("bcryptjs");
const jwt = require("jsonwebtoken");

const {
  jwtSecret,
  jwtExpiresIn,
  bcryptRounds
} = require("../config/env");

const authRepository = require("../repositories/auth.repository");

async function register({ email, password }) {
  const normalizedEmail = email.toLowerCase().trim();

  const existingUser =
    await authRepository.findUserByEmail(normalizedEmail);

  if (existingUser) {
    const error = new Error("User already exists");
    error.statusCode = 409;
    throw error;
  }

  const passwordHash = await bcrypt.hash(
    password,
    bcryptRounds
  );

  const user = await authRepository.createUser({
    email: normalizedEmail,
    passwordHash
  });

  return user;
}

async function login({ email, password }) {
  const normalizedEmail = email.toLowerCase().trim();

  const user =
    await authRepository.findUserByEmail(normalizedEmail);

  if (!user) {
    const error = new Error("Invalid email or password");
    error.statusCode = 401;
    throw error;
  }

  if (!user.is_active) {
    const error = new Error("User account is inactive");
    error.statusCode = 403;
    throw error;
  }

  const passwordMatches = await bcrypt.compare(
    password,
    user.password_hash
  );

  if (!passwordMatches) {
    const error = new Error("Invalid email or password");
    error.statusCode = 401;
    throw error;
  }

  const token = jwt.sign(
    {
      sub: user.id,
      email: user.email,
      role: user.role
    },
    jwtSecret,
    {
      expiresIn: jwtExpiresIn
    }
  );

  return {
    accessToken: token,
    tokenType: "Bearer",
    expiresIn: jwtExpiresIn
  };
}

async function getCurrentUser(userId) {
  const user =
    await authRepository.findUserById(userId);

  if (!user) {
    const error = new Error("User not found");
    error.statusCode = 404;
    throw error;
  }

  return user;
}

function verifyToken(token) {
  return jwt.verify(token, jwtSecret);
}

module.exports = {
  register,
  login,
  getCurrentUser,
  verifyToken
};
