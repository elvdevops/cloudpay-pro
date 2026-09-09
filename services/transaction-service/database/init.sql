CREATE EXTENSION IF NOT EXISTS "pgcrypto";

CREATE TABLE IF NOT EXISTS transactions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    transaction_reference VARCHAR(100)
        NOT NULL UNIQUE,

    payment_id UUID,

    user_id UUID NOT NULL,

    transaction_type VARCHAR(30)
        NOT NULL,

    amount NUMERIC(20, 2)
        NOT NULL
        CHECK (amount > 0),

    currency VARCHAR(3)
        NOT NULL,

    source_account VARCHAR(100),

    destination_account VARCHAR(100),

    status VARCHAR(20)
        NOT NULL DEFAULT 'PENDING',

    description TEXT,

    idempotency_key VARCHAR(255)
        NOT NULL,

    created_at TIMESTAMPTZ
        NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ
        NOT NULL DEFAULT NOW(),

    CONSTRAINT transactions_type_check
        CHECK (
            transaction_type IN (
                'PAYMENT',
                'TRANSFER',
                'DEPOSIT',
                'WITHDRAWAL',
                'REFUND',
                'REVERSAL'
            )
        ),

    CONSTRAINT transactions_status_check
        CHECK (
            status IN (
                'PENDING',
                'PROCESSING',
                'COMPLETED',
                'FAILED',
                'CANCELLED'
            )
        ),

    CONSTRAINT transactions_currency_check
        CHECK (
            currency IN (
                'NGN',
                'USD',
                'GBP',
                'EUR'
            )
        ),

    CONSTRAINT transactions_idempotency_unique
        UNIQUE (
            user_id,
            idempotency_key
        )
);

CREATE INDEX IF NOT EXISTS
idx_transactions_user_id
ON transactions(user_id);

CREATE INDEX IF NOT EXISTS
idx_transactions_payment_id
ON transactions(payment_id);

CREATE INDEX IF NOT EXISTS
idx_transactions_status
ON transactions(status);

CREATE INDEX IF NOT EXISTS
idx_transactions_type
ON transactions(transaction_type);

CREATE INDEX IF NOT EXISTS
idx_transactions_created_at
ON transactions(created_at);
