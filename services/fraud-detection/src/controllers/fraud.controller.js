const fraudService =
  require(
    "../services/fraud.service"
  );


async function assessTransaction(
  req,
  res,
  next
) {
  try {
    const result =
      await fraudService
        .assessTransaction(
          req.body
        );

    return res
      .status(
        result.duplicate
          ? 200
          : 201
      )
      .json({
        message:
          result.duplicate
            ? "Existing fraud assessment returned"
            : "Transaction assessed successfully",

        assessment:
          result.assessment
      });
  } catch (error) {
    next(error);
  }
}


async function getAssessment(
  req,
  res,
  next
) {
  try {
    const assessment =
      await fraudService
        .getAssessment(
          req.params.transactionId
        );

    return res.status(200).json({
      assessment
    });
  } catch (error) {
    next(error);
  }
}


async function getUserAssessments(
  req,
  res,
  next
) {
  try {
    const assessments =
      await fraudService
        .getUserAssessments(
          req.user.sub,
          req.query.limit
        );

    return res.status(200).json({
      assessments
    });
  } catch (error) {
    next(error);
  }
}


module.exports = {
  assessTransaction,
  getAssessment,
  getUserAssessments
};
