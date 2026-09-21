const {
  v4: uuidv4
} = require("uuid");

const repository =
  require("../repositories/ledger.repository");

const ALLOWED_ACCOUNT_TYPES = [
  "ASSET",
  "LIABILITY",
  "EQUITY",
  "REVENUE",
  "EXPENSE"
];

const ALLOWED_CURRENCIES = [
  "NGN",
  "USD",
  "GBP",
  "EUR"
];

const ALLOWED_ENTRY_TYPES = [
  "DEBIT",
  "CREDIT"
];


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


async function createAccount({
  accountNumber,
  accountName,
  accountType,
  currency,
  userId
}) {
  if (
    !accountNumber ||
    !accountName
  ) {
    throw createError(
      "Account number and account name are required",
      400
    );
  }

  if (
    !ALLOWED_ACCOUNT_TYPES
      .includes(accountType)
  ) {
    throw createError(
      "Invalid account type",
      400
    );
  }

  if (
    !ALLOWED_CURRENCIES
      .includes(currency)
  ) {
    throw createError(
      "Unsupported currency",
      400
    );
  }

  const existing =
    await repository
      .findAccountByNumber(
        accountNumber
      );

  if (existing) {
    throw createError(
      "Account already exists",
      409
    );
  }

  return repository.createAccount({
    accountNumber,
    accountName,
    accountType,
    currency,
    userId
  });
}


async function getAccount(
  accountId
) {
  const account =
    await repository
      .findAccountById(
        accountId
      );

  if (!account) {
    throw createError(
      "Ledger account not found",
      404
    );
  }

  return account;
}


async function getAccountByNumber(
  accountNumber
) {
  const account =
    await repository
      .findAccountByNumber(
        accountNumber
      );

  if (!account) {
    throw createError(
      "Ledger account not found",
      404
    );
  }

  return account;
}


async function postJournalEntry({
  transactionId,
  userId,
  transactionType,
  currency,
  description,
  entries,
  idempotencyKey
}) {
  if (
    !transactionType ||
    !currency ||
    !Array.isArray(entries)
  ) {
    throw createError(
      "transactionType, currency and entries are required",
      400
    );
  }

  if (
    !ALLOWED_CURRENCIES
      .includes(currency)
  ) {
    throw createError(
      "Unsupported currency",
      400
    );
  }

  if (entries.length < 2) {
    throw createError(
      "A journal entry requires at least two ledger entries",
      400
    );
  }

  let totalDebits = 0;
  let totalCredits = 0;

  for (const entry of entries) {
    if (
      !entry.accountId ||
      !entry.entryType ||
      entry.amount === undefined
    ) {
      throw createError(
        "Each ledger entry requires accountId, entryType and amount",
        400
      );
    }

    if (
      !ALLOWED_ENTRY_TYPES
        .includes(entry.entryType)
    ) {
      throw createError(
        "Invalid ledger entry type",
        400
      );
    }

    const amount =
      Number(entry.amount);

    if (
      !Number.isFinite(amount) ||
      amount <= 0
    ) {
      throw createError(
        "Ledger entry amount must be greater than zero",
        400
      );
    }

    if (
      entry.entryType === "DEBIT"
    ) {
      totalDebits += amount;
    }

    if (
      entry.entryType === "CREDIT"
    ) {
      totalCredits += amount;
    }
  }

  const PRECISION = 100000000; // 10^8 subunits
  const debitsInt  = Math.round(totalDebits  * PRECISION);
  const creditsInt = Math.round(totalCredits * PRECISION);
  if (debitsInt !== creditsInt) {
    throw createError(
      `Ledger transaction is not balanced: total debits ${totalDebits} must equal total credits ${totalCredits}`,
      400
    );
  }

  for (const entry of entries) {
    const account =
      await repository
        .findAccountById(
          entry.accountId
        );

    if (!account) {
      throw createError(
        `Ledger account not found: ${entry.accountId}`,
        404
      );
    }

    if (
      account.status !== "ACTIVE"
    ) {
      throw createError(
        `Ledger account is not active: ${account.account_number}`,
        400
      );
    }

    if (
      account.currency !== currency
    ) {
      throw createError(
        `Currency mismatch for account ${account.account_number}`,
        400
      );
    }
  }

  const existing =
    await repository
      .findByIdempotencyKey(
        userId,
        idempotencyKey
      );

  if (existing) {
    return {
      transaction: existing,
      duplicate: true
    };
  }

  const transactionReference =
    `LEDGER-${Date.now()}-${uuidv4()
      .split("-")[0]
      .toUpperCase()}`;

  const client =
    await repository.pool
      .connect();

  try {
    await client.query(
      "BEGIN"
    );

    const ledgerTransaction =
      await repository
        .createLedgerTransaction(
          client,
          {
            transactionReference,
            transactionId,
            userId,
            transactionType,
            currency,
            description,
            idempotencyKey
          }
        );

    const createdEntries = [];

    for (
      const entry of entries
    ) {
      const ledgerEntry =
        await repository
          .createLedgerEntry(
            client,
            {
              ledgerTransactionId:
                ledgerTransaction.id,
              ledgerAccountId:
                entry.accountId,
              entryType:
                entry.entryType,
              amount:
                Number(entry.amount),
              currency,
              description:
                entry.description
            }
          );

      createdEntries.push(
        ledgerEntry
      );
    }

    await client.query(
      "COMMIT"
    );

    return {
      transaction:
        ledgerTransaction,
      entries:
        createdEntries,
      duplicate: false
    };
  } catch (error) {
    await client.query(
      "ROLLBACK"
    );

    throw error;
  } finally {
    client.release();
  }
}


async function getTransaction(
  transactionId
) {
  const transaction =
    await repository
      .findTransactionById(
        transactionId
      );

  if (!transaction) {
    throw createError(
      "Ledger transaction not found",
      404
    );
  }

  const entries =
    await repository
      .findEntriesByTransactionId(
        transactionId
      );

  return {
    transaction,
    entries
  };
}


async function getTransactionByReference(
  reference
) {
  const transaction =
    await repository
      .findTransactionByReference(
        reference
      );

  if (!transaction) {
    throw createError(
      "Ledger transaction not found",
      404
    );
  }

  const entries =
    await repository
      .findEntriesByTransactionId(
        transaction.id
      );

  return {
    transaction,
    entries
  };
}


async function getAccountEntries(
  accountId
) {
  const account =
    await repository
      .findAccountById(
        accountId
      );

  if (!account) {
    throw createError(
      "Ledger account not found",
      404
    );
  }

  const entries =
    await repository
      .findEntriesByAccount(
        accountId
      );

  return {
    account,
    entries
  };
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
