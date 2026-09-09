const pool =
  require("../config/database");


async function findAccountById(
  accountId
) {
  const query = `
    SELECT
      id,
      account_number,
      account_name,
      account_type,
      currency,
      user_id,
      status,
      created_at,
      updated_at
    FROM ledger_accounts
    WHERE id = $1
    LIMIT 1
  `;

  const result =
    await pool.query(
      query,
      [accountId]
    );

  return result.rows[0] || null;
}


async function findAccountByNumber(
  accountNumber
) {
  const query = `
    SELECT
      id,
      account_number,
      account_name,
      account_type,
      currency,
      user_id,
      status,
      created_at,
      updated_at
    FROM ledger_accounts
    WHERE account_number = $1
    LIMIT 1
  `;

  const result =
    await pool.query(
      query,
      [accountNumber]
    );

  return result.rows[0] || null;
}


async function findTransactionById(
  transactionId
) {
  const query = `
    SELECT
      id,
      transaction_reference,
      transaction_id,
      user_id,
      transaction_type,
      currency,
      description,
      status,
      idempotency_key,
      created_at
    FROM ledger_transactions
    WHERE id = $1
    LIMIT 1
  `;

  const result =
    await pool.query(
      query,
      [transactionId]
    );

  return result.rows[0] || null;
}


async function findTransactionByReference(
  reference
) {
  const query = `
    SELECT
      id,
      transaction_reference,
      transaction_id,
      user_id,
      transaction_type,
      currency,
      description,
      status,
      idempotency_key,
      created_at
    FROM ledger_transactions
    WHERE transaction_reference = $1
    LIMIT 1
  `;

  const result =
    await pool.query(
      query,
      [reference]
    );

  return result.rows[0] || null;
}


async function findByIdempotencyKey(
  userId,
  idempotencyKey
) {
  const query = `
    SELECT
      id,
      transaction_reference,
      transaction_id,
      user_id,
      transaction_type,
      currency,
      description,
      status,
      idempotency_key,
      created_at
    FROM ledger_transactions
    WHERE
      user_id = $1
      AND idempotency_key = $2
    LIMIT 1
  `;

  const result =
    await pool.query(
      query,
      [
        userId,
        idempotencyKey
      ]
    );

  return result.rows[0] || null;
}


async function createAccount({
  accountNumber,
  accountName,
  accountType,
  currency,
  userId
}) {
  const query = `
    INSERT INTO ledger_accounts (
      account_number,
      account_name,
      account_type,
      currency,
      user_id
    )
    VALUES (
      $1,
      $2,
      $3,
      $4,
      $5
    )
    RETURNING
      id,
      account_number,
      account_name,
      account_type,
      currency,
      user_id,
      status,
      created_at,
      updated_at
  `;

  const result =
    await pool.query(
      query,
      [
        accountNumber,
        accountName,
        accountType,
        currency,
        userId || null
      ]
    );

  return result.rows[0];
}


async function createLedgerTransaction(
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
) {
  const query = `
    INSERT INTO ledger_transactions (
      transaction_reference,
      transaction_id,
      user_id,
      transaction_type,
      currency,
      description,
      status,
      idempotency_key
    )
    VALUES (
      $1,
      $2,
      $3,
      $4,
      $5,
      $6,
      'POSTED',
      $7
    )
    RETURNING
      id,
      transaction_reference,
      transaction_id,
      user_id,
      transaction_type,
      currency,
      description,
      status,
      idempotency_key,
      created_at
  `;

  const result =
    await client.query(
      query,
      [
        transactionReference,
        transactionId || null,
        userId || null,
        transactionType,
        currency,
        description || null,
        idempotencyKey
      ]
    );

  return result.rows[0];
}


async function createLedgerEntry(
  client,
  {
    ledgerTransactionId,
    ledgerAccountId,
    entryType,
    amount,
    currency,
    description
  }
) {
  const query = `
    INSERT INTO ledger_entries (
      ledger_transaction_id,
      ledger_account_id,
      entry_type,
      amount,
      currency,
      description
    )
    VALUES (
      $1,
      $2,
      $3,
      $4,
      $5,
      $6
    )
    RETURNING
      id,
      ledger_transaction_id,
      ledger_account_id,
      entry_type,
      amount,
      currency,
      description,
      created_at
  `;

  const result =
    await client.query(
      query,
      [
        ledgerTransactionId,
        ledgerAccountId,
        entryType,
        amount,
        currency,
        description || null
      ]
    );

  return result.rows[0];
}


async function findEntriesByTransactionId(
  transactionId
) {
  const query = `
    SELECT
      le.id,
      le.ledger_transaction_id,
      le.ledger_account_id,
      la.account_number,
      la.account_name,
      le.entry_type,
      le.amount,
      le.currency,
      le.description,
      le.created_at
    FROM ledger_entries le
    INNER JOIN ledger_accounts la
      ON la.id = le.ledger_account_id
    WHERE
      le.ledger_transaction_id = $1
    ORDER BY le.created_at ASC
  `;

  const result =
    await pool.query(
      query,
      [transactionId]
    );

  return result.rows;
}


async function findEntriesByAccount(
  accountId
) {
  const query = `
    SELECT
      le.id,
      le.ledger_transaction_id,
      le.ledger_account_id,
      la.account_number,
      la.account_name,
      le.entry_type,
      le.amount,
      le.currency,
      le.description,
      le.created_at
    FROM ledger_entries le
    INNER JOIN ledger_accounts la
      ON la.id = le.ledger_account_id
    WHERE
      le.ledger_account_id = $1
    ORDER BY le.created_at DESC
  `;

  const result =
    await pool.query(
      query,
      [accountId]
    );

  return result.rows;
}


module.exports = {
  pool,
  findAccountById,
  findAccountByNumber,
  findTransactionById,
  findTransactionByReference,
  findByIdempotencyKey,
  createAccount,
  createLedgerTransaction,
  createLedgerEntry,
  findEntriesByTransactionId,
  findEntriesByAccount
};
