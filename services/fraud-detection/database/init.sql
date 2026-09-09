CREATE EXTENSION IF NOT EXISTS "pgcrypto";


CREATE TABLE IF NOT EXISTS fraud_assessments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    transaction_id UUID
        NOT NULL,

    user_id UUID
        NOT NULL,

    amount NUMERIC(20, 2)
        NOT NULL,

    currency VARCHAR(3)
        NOT NULL,

    risk_score INTEGER
        NOT NULL,

    risk_level VARCHAR(20)
        NOT NULL,

    decision VARCHAR(20)
        NOT NULL,

    risk_factors JSONB
        NOT NULL DEFAULT '[]',

    metadata JSONB,

    created_at TIMESTAMPTZ
        NOT NULL DEFAULT NOW(),

    CONSTRAINT fraud_score_check
        CHECK (
            risk_score >= 0
            AND risk_score <= 100
        ),

    CONSTRAINT fraud_risk_level_check
        CHECK (
            risk_level IN (
                'LOW',
                'MEDIUM',
                'HIGH',
                'CRITICAL'
            )
        ),

    CONSTRAINT fraud_decision_check
        CHECK (
            decision IN (
                'ALLOW',
                'REVIEW',
                'BLOCK'
            )
        )
);


CREATE INDEX IF NOT EXISTS
idx_fraud_transaction_id
ON fraud_assessments(
    transaction_id
);


CREATE INDEX IF NOT EXISTS
idx_fraud_user_id
ON fraud_assessments(
    user_id
);


CREATE INDEX IF NOT EXISTS
idx_fraud_decision
ON fraud_assessments(
    decision
);


CREATE INDEX IF NOT EXISTS
idx_fraud_risk_level
ON fraud_assessments(
    risk_level
);


CREATE INDEX IF NOT EXISTS
idx_fraud_created_at
ON fraud_assessments(
    created_at
);
