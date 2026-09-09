CREATE EXTENSION IF NOT EXISTS "pgcrypto";


CREATE TABLE IF NOT EXISTS audit_logs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    event_type VARCHAR(50)
        NOT NULL,

    action VARCHAR(100)
        NOT NULL,

    actor_id UUID,

    actor_type VARCHAR(20)
        NOT NULL DEFAULT 'SYSTEM',

    service VARCHAR(100)
        NOT NULL,

    resource_type VARCHAR(100),

    resource_id UUID,

    status VARCHAR(20)
        NOT NULL DEFAULT 'SUCCESS',

    ip_address INET,

    user_agent TEXT,

    metadata JSONB,

    created_at TIMESTAMPTZ
        NOT NULL DEFAULT NOW()
);


CREATE INDEX IF NOT EXISTS
idx_audit_event_type
ON audit_logs(
    event_type
);


CREATE INDEX IF NOT EXISTS
idx_audit_actor_id
ON audit_logs(
    actor_id
);


CREATE INDEX IF NOT EXISTS
idx_audit_service
ON audit_logs(
    service
);


CREATE INDEX IF NOT EXISTS
idx_audit_resource
ON audit_logs(
    resource_type,
    resource_id
);


CREATE INDEX IF NOT EXISTS
idx_audit_created_at
ON audit_logs(
    created_at
);


CREATE INDEX IF NOT EXISTS
idx_audit_status
ON audit_logs(
    status
);
