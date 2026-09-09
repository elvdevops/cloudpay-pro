const jwt = require("jsonwebtoken");

const {
  jwtSecret
} = require("../config/env");

function authenticate(
  req,
  res,
  next
) {
  try {
    const authorization =
      req.headers.authorization;

    if (!authorization) {
      return res.status(401).json({
        error:
          "Authorization header is required"
      });
    }

    const [scheme, token] =
      authorization.split(" ");

    if (
      scheme !== "Bearer" ||
      !token
    ) {
      return res.status(401).json({
        error:
          "Invalid authorization format"
      });
    }

    const decoded =
      jwt.verify(
        token,
        jwtSecret
      );

    req.user = decoded;

    next();
  } catch (error) {
    return res.status(401).json({
      error:
        "Invalid or expired token"
    });
  }
}

module.exports = {
  authenticate
};
