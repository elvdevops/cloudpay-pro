const repository =
  require(
    "../repositories/report.repository"
  );


function createError(
  message,
  statusCode
) {
  const error =
    new Error(message);

  error.statusCode =
    statusCode;

  return error;
}


function validateDateRange(
  startDate,
  endDate
) {
  if (
    !startDate ||
    !endDate
  ) {
    throw createError(
      "startDate and endDate are required",
      400
    );
  }

  const start =
    new Date(startDate);

  const end =
    new Date(endDate);

  if (
    Number.isNaN(
      start.getTime()
    ) ||
    Number.isNaN(
      end.getTime()
    )
  ) {
    throw createError(
      "Invalid date format",
      400
    );
  }

  if (start >= end) {
    throw createError(
      "startDate must be before endDate",
      400
    );
  }

  return {
    start,
    end
  };
}


async function getTransactionSummary(
  startDate,
  endDate
) {
  const dates =
    validateDateRange(
      startDate,
      endDate
    );

  return repository
    .getTransactionSummary({
      startDate:
        dates.start,
      endDate:
        dates.end
    });
}


async function getPaymentSummary(
  startDate,
  endDate
) {
  const dates =
    validateDateRange(
      startDate,
      endDate
    );

  return repository
    .getPaymentSummary({
      startDate:
        dates.start,
      endDate:
        dates.end
    });
}


async function getDailyTransactionReport(
  startDate,
  endDate
) {
  const dates =
    validateDateRange(
      startDate,
      endDate
    );

  return repository
    .getDailyTransactionReport({
      startDate:
        dates.start,
      endDate:
        dates.end
    });
}


async function getDailyPaymentReport(
  startDate,
  endDate
) {
  const dates =
    validateDateRange(
      startDate,
      endDate
    );

  return repository
    .getDailyPaymentReport({
      startDate:
        dates.start,
      endDate:
        dates.end
    });
}


async function getFraudSummary(
  startDate,
  endDate
) {
  const dates =
    validateDateRange(
      startDate,
      endDate
    );

  return repository
    .getFraudSummary({
      startDate:
        dates.start,
      endDate:
        dates.end
    });
}


async function getRevenueSummary(
  startDate,
  endDate
) {
  const dates =
    validateDateRange(
      startDate,
      endDate
    );

  return repository
    .getRevenueSummary({
      startDate:
        dates.start,
      endDate:
        dates.end
    });
}


async function getDashboard(
  startDate,
  endDate
) {
  const dates =
    validateDateRange(
      startDate,
      endDate
    );

  const [
    transactions,
    payments,
    fraud,
    revenue
  ] = await Promise.all([
    repository.getTransactionSummary(
      dates
    ),

    repository.getPaymentSummary(
      dates
    ),

    repository.getFraudSummary(
      dates
    ),

    repository.getRevenueSummary(
      dates
    )
  ]);

  return {
    period: {
      startDate:
        dates.start,

      endDate:
        dates.end
    },

    transactions,
    payments,
    fraud,
    revenue
  };
}


module.exports = {
  getTransactionSummary,
  getPaymentSummary,
  getDailyTransactionReport,
  getDailyPaymentReport,
  getFraudSummary,
  getRevenueSummary,
  getDashboard
};
