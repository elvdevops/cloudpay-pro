CREATE EXTENSION IF NOT EXISTS "pgcrypto";


CREATE TABLE IF NOT EXISTS notifications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID,

    notification_type VARCHAR(50)
        NOT NULL,

    channel VARCHAR(20)
        NOT NULL,

    recipient VARCHAR(255)
        NOT NULL,

    subject VARCHAR(255),

    message TEXT
        NOT NULL,

    metadata JSONB,

    status VARCHAR(20)
        NOT NULL DEFAULT 'PENDING',

    provider VARCHAR(50),

    provider_message_id VARCHAR(255),

    error_message TEXT,

    idempotency_key VARCHAR(255)
        NOT NULL,

    created_at TIMESTAMPTZ
        NOT NULL DEFAULT NOW(),

    sent_at TIMESTAMPTZ,

    updated_at TIMESTAMPTZ
        NOT NULL DEFAULT NOW(),

    CONSTRAINT notification_channel_check
        CHECK (
            channel IN (
                'EMAIL',
                'SMS',
                'PUSH'
            )
        ),

    CONSTRAINT notification_status_check
        CHECK (
            status IN (
                'PENDING',
                'SENT',
                'FAILED'
            )
        )
);


CREATE UNIQUE INDEX IF NOT EXISTS
idx_notifications_idempotency
ON notifications(
    user_id,
    idempotency_key
);


CREATE INDEX IF NOT EXISTS
idx_notifications_user_id
ON notifications(user_id);


CREATE INDEX IF NOT EXISTS
idx_notifications_status
ON notifications(status);


CREATE INDEX IF NOT EXISTS
idx_notifications_created_at
ON notifications(created_at);


CREATE INDEX IF NOT EXISTS
idx_notifications_channel
ON notifications(channel);
