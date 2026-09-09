CREATE EXTENSION IF NOT EXISTS "pgcrypto";


CREATE TABLE IF NOT EXISTS ledger_accounts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    account_number VARCHAR(100)
        NOT NULL UNIQUE,

    account_name VARCHAR(255)
        NOT NULL,

    account_type VARCHAR(30)
        NOT NULL,

    currency VARCHAR(3)
        NOT NULL,

    user_id UUID,

    status VARCHAR(20)
        NOT NULL DEFAULT 'ACTIVE',

    created_at TIMESTAMPTZ
        NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ
        NOT NULL DEFAULT NOW(),

    CONSTRAINT ledger_account_type_check
        CHECK (
            account_type IN (
                'ASSET',
                'LIABILITY',
                'EQUITY',
                'REVENUE',
                'EXPENSE'
            )
        ),

    CONSTRAINT ledger_account_status_check
        CHECK (
            status IN (
                'ACTIVE',
                'SUSPENDED',
                'CLOSED'
            )
        ),

    CONSTRAINT ledger_account_currency_check
        CHECK (
            currency IN (
                'NGN',
                'USD',
                'GBP',
                'EUR'
            )
        )
);


CREATE TABLE IF NOT EXISTS ledger_transactions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    transaction_reference VARCHAR(100)
        NOT NULL UNIQUE,

    transaction_id UUID,

    user_id UUID,

    transaction_type VARCHAR(30)
        NOT NULL,

    currency VARCHAR(3)
        NOT NULL,

    description TEXT,

    status VARCHAR(20)
        NOT NULL DEFAULT 'POSTED',

    idempotency_key VARCHAR(255)
        NOT NULL,

    created_at TIMESTAMPTZ
        NOT NULL DEFAULT NOW(),

    CONSTRAINT ledger_transaction_status_check
        CHECK (
            status IN (
                'PENDING',
                'POSTED',
                'REVERSED'
            )
        ),

    CONSTRAINT ledger_transaction_currency_check
        CHECK (
            currency IN (
                'NGN',
                'USD',
                'GBP',
                'EUR'
            )
        ),

    CONSTRAINT ledger_transaction_idempotency_unique
        UNIQUE (
            user_id,
            idempotency_key
        )
);


CREATE TABLE IF NOT EXISTS ledger_entries (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    ledger_transaction_id UUID
        NOT NULL
        REFERENCES ledger_transactions(id),

    ledger_account_id UUID
        NOT NULL
        REFERENCES ledger_accounts(id),

    entry_type VARCHAR(10)
        NOT NULL,

    amount NUMERIC(20, 2)
        NOT NULL,

    currency VARCHAR(3)
        NOT NULL,

    description TEXT,

    created_at TIMESTAMPTZ
        NOT NULL DEFAULT NOW(),

    CONSTRAINT ledger_entry_type_check
        CHECK (
            entry_type IN (
                'DEBIT',
                'CREDIT'
            )
        ),

    CONSTRAINT ledger_entry_amount_check
        CHECK (
            amount > 0
        ),

    CONSTRAINT ledger_entry_currency_check
        CHECK (
            currency IN (
                'NGN',
                'USD',
                'GBP',
                'EUR'
            )
        )
);


CREATE INDEX IF NOT EXISTS
idx_ledger_accounts_user_id
ON ledger_accounts(user_id);


CREATE INDEX IF NOT EXISTS
idx_ledger_accounts_account_number
ON ledger_accounts(account_number);


CREATE INDEX IF NOT EXISTS
idx_ledger_transactions_transaction_id
ON ledger_transactions(transaction_id);


CREATE INDEX IF NOT EXISTS
idx_ledger_transactions_user_id
ON ledger_transactions(user_id);


CREATE INDEX IF NOT EXISTS
idx_ledger_transactions_created_at
ON ledger_transactions(created_at);


CREATE INDEX IF NOT EXISTS
idx_ledger_entries_transaction
ON ledger_entries(ledger_transaction_id);


CREATE INDEX IF NOT EXISTS
idx_ledger_entries_account
ON ledger_entries(ledger_account_id);
