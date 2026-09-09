function errorHandler(
  error,
  req,
  res,
  next
) {
  console.error(
    error
  );

  const statusCode =
    error.statusCode || 500;

  return res
    .status(statusCode)
    .json({
      error:
        statusCode === 500
          ? "Internal server error"
          : error.message
    });
}

module.exports = {
  errorHandler
};
