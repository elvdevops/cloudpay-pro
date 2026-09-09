CREATE EXTENSION IF NOT EXISTS "pgcrypto";

CREATE TABLE IF NOT EXISTS payments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    payment_reference VARCHAR(100)
        NOT NULL UNIQUE,

    user_id UUID NOT NULL,

    amount NUMERIC(20, 2)
        NOT NULL
        CHECK (amount > 0),

    currency VARCHAR(3)
        NOT NULL,

    payment_method VARCHAR(30)
        NOT NULL,

    description TEXT,

    status VARCHAR(20)
        NOT NULL DEFAULT 'PENDING',

    idempotency_key VARCHAR(255)
        NOT NULL,

    created_at TIMESTAMPTZ
        NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ
        NOT NULL DEFAULT NOW(),

    CONSTRAINT payments_status_check
        CHECK (
            status IN (
                'PENDING',
                'PROCESSING',
                'COMPLETED',
                'FAILED',
                'CANCELLED'
            )
        ),

    CONSTRAINT payments_currency_check
        CHECK (
            currency IN (
                'NGN',
                'USD',
                'GBP',
                'EUR'
            )
        ),

    CONSTRAINT payments_method_check
        CHECK (
            payment_method IN (
                'card',
                'bank_transfer',
                'wallet'
            )
        ),

    CONSTRAINT payments_idempotency_unique
        UNIQUE (
            user_id,
            idempotency_key
        )
);

CREATE INDEX IF NOT EXISTS
idx_payments_user_id
ON payments(user_id);

CREATE INDEX IF NOT EXISTS
idx_payments_status
ON payments(status);

CREATE INDEX IF NOT EXISTS
idx_payments_created_at
ON payments(created_at);
