const ledgerService =
  require("../services/ledger.service");


async function createAccount(
  req,
  res,
  next
) {
  try {
    const {
      accountNumber,
      accountName,
      accountType,
      currency
    } = req.body;

    if (
      !accountNumber ||
      !accountName ||
      !accountType ||
      !currency
    ) {
      return res.status(400).json({
        error:
          "accountNumber, accountName, accountType and currency are required"
      });
    }

    const account =
      await ledgerService
        .createAccount({
          accountNumber,
          accountName,
          accountType:
            accountType.toUpperCase(),
          currency:
            currency.toUpperCase(),
          userId:
            req.user.sub
        });

    return res.status(201).json({
      message:
        "Ledger account created successfully",
      account
    });
  } catch (error) {
    next(error);
  }
}


async function getAccount(
  req,
  res,
  next
) {
  try {
    const account =
      await ledgerService
        .getAccount(
          req.params.id
        );

    return res.status(200).json({
      account
    });
  } catch (error) {
    next(error);
  }
}


async function getAccountByNumber(
  req,
  res,
  next
) {
  try {
    const account =
      await ledgerService
        .getAccountByNumber(
          req.params.accountNumber
        );

    return res.status(200).json({
      account
    });
  } catch (error) {
    next(error);
  }
}


async function postJournalEntry(
  req,
  res,
  next
) {
  try {
    const {
      transactionId,
      transactionType,
      currency,
      description,
      entries
    } = req.body;

    const result =
      await ledgerService
        .postJournalEntry({
          transactionId,
          userId:
            req.user.sub,
          transactionType,
          currency:
            currency
              ?.toUpperCase(),
          description,
          entries:
            entries?.map(
              (entry) => ({
                ...entry,
                entryType:
                  entry.entryType
                    ?.toUpperCase()
              })
            ),
          idempotencyKey:
            req.idempotencyKey
        });

    return res
      .status(
        result.duplicate
          ? 200
          : 201
      )
      .json({
        message:
          result.duplicate
            ? "Existing ledger transaction returned"
            : "Ledger transaction posted successfully",
        transaction:
          result.transaction,
        entries:
          result.entries || undefined
      });
  } catch (error) {
    next(error);
  }
}


async function getTransaction(
  req,
  res,
  next
) {
  try {
    const result =
      await ledgerService
        .getTransaction(
          req.params.id
        );

    return res.status(200).json(
      result
    );
  } catch (error) {
    next(error);
  }
}


async function getTransactionByReference(
  req,
  res,
  next
) {
  try {
    const result =
      await ledgerService
        .getTransactionByReference(
          req.params.reference
        );

    return res.status(200).json(
      result
    );
  } catch (error) {
    next(error);
  }
}


async function getAccountEntries(
  req,
  res,
  next
) {
  try {
    const result =
      await ledgerService
        .getAccountEntries(
          req.params.id
        );

    return res.status(200).json(
      result
    );
  } catch (error) {
    next(error);
  }
}


module.exports = {
  createAccount,
  getAccount,
  getAccountByNumber,
  postJournalEntry,
  getTransaction,
  getTransactionByReference,
  getAccountEntries
};
