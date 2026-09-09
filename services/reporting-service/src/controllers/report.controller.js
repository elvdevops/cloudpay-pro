const reportService =
  require(
    "../services/report.service"
  );


function getDateRange(req) {
  return {
    startDate:
      req.query.startDate,

    endDate:
      req.query.endDate
  };
}


async function getDashboard(
  req,
  res,
  next
) {
  try {
    const {
      startDate,
      endDate
    } = getDateRange(req);

    const report =
      await reportService
        .getDashboard(
          startDate,
          endDate
        );

    return res.status(200).json({
      report
    });
  } catch (error) {
    next(error);
  }
}


async function getTransactionSummary(
  req,
  res,
  next
) {
  try {
    const {
      startDate,
      endDate
    } = getDateRange(req);

    const report =
      await reportService
        .getTransactionSummary(
          startDate,
          endDate
        );

    return res.status(200).json({
      report
    });
  } catch (error) {
    next(error);
  }
}


async function getPaymentSummary(
  req,
  res,
  next
) {
  try {
    const {
      startDate,
      endDate
    } = getDateRange(req);

    const report =
      await reportService
        .getPaymentSummary(
          startDate,
          endDate
        );

    return res.status(200).json({
      report
    });
  } catch (error) {
    next(error);
  }
}


async function getDailyTransactions(
  req,
  res,
  next
) {
  try {
    const {
      startDate,
      endDate
    } = getDateRange(req);

    const report =
      await reportService
        .getDailyTransactionReport(
          startDate,
          endDate
        );

    return res.status(200).json({
      report
    });
  } catch (error) {
    next(error);
  }
}


async function getDailyPayments(
  req,
  res,
  next
) {
  try {
    const {
      startDate,
      endDate
    } = getDateRange(req);

    const report =
      await reportService
        .getDailyPaymentReport(
          startDate,
          endDate
        );

    return res.status(200).json({
      report
    });
  } catch (error) {
    next(error);
  }
}


async function getFraudSummary(
  req,
  res,
  next
) {
  try {
    const {
      startDate,
      endDate
    } = getDateRange(req);

    const report =
      await reportService
        .getFraudSummary(
          startDate,
          endDate
        );

    return res.status(200).json({
      report
    });
  } catch (error) {
    next(error);
  }
}


async function getRevenueSummary(
  req,
  res,
  next
) {
  try {
    const {
      startDate,
      endDate
    } = getDateRange(req);

    const report =
      await reportService
        .getRevenueSummary(
          startDate,
          endDate
        );

    return res.status(200).json({
      report
    });
  } catch (error) {
    next(error);
  }
}


module.exports = {
  getDashboard,
  getTransactionSummary,
  getPaymentSummary,
  getDailyTransactions,
  getDailyPayments,
  getFraudSummary,
  getRevenueSummary
};
