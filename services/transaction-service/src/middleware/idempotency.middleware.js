function requireIdempotencyKey(
  req,
  res,
  next
) {
  const idempotencyKey =
    req.headers["idempotency-key"];

  if (!idempotencyKey) {
    return res.status(400).json({
      error:
        "Idempotency-Key header is required"
    });
  }

  if (
    typeof idempotencyKey !== "string" ||
    idempotencyKey.length < 10 ||
    idempotencyKey.length > 255
  ) {
    return res.status(400).json({
      error:
        "Invalid Idempotency-Key"
    });
  }

  req.idempotencyKey =
    idempotencyKey;

  next();
}

module.exports = {
  requireIdempotencyKey
};
