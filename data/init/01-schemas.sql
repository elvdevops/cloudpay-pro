-- GeneraPay PostgreSQL Initialization Script
-- This script creates all per-service database schemas.
-- Each service uses an isolated schema within the shared 'generapay' database.
-- For production, each service should have its own dedicated RDS database.

CREATE SCHEMA IF NOT EXISTS auth;
CREATE SCHEMA IF NOT EXISTS users;
CREATE SCHEMA IF NOT EXISTS payments;
CREATE SCHEMA IF NOT EXISTS transactions;
CREATE SCHEMA IF NOT EXISTS ledger;
CREATE SCHEMA IF NOT EXISTS notifications;
CREATE SCHEMA IF NOT EXISTS reporting;
CREATE SCHEMA IF NOT EXISTS fraud;
CREATE SCHEMA IF NOT EXISTS audit;

-- Enable UUID extension (used by all services)
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- ============================================================
-- AUTH SCHEMA
-- ============================================================
CREATE TABLE IF NOT EXISTS auth.users (
    id            UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    email         VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role          VARCHAR(50) NOT NULL DEFAULT 'customer',
    is_active     BOOLEAN NOT NULL DEFAULT TRUE,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_auth_users_email ON auth.users(email);

-- ============================================================
-- USERS SCHEMA
-- ============================================================
CREATE TABLE IF NOT EXISTS users.profiles (
    id             UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    auth_user_id   UUID NOT NULL,
    first_name     VARCHAR(100),
    last_name      VARCHAR(100),
    phone          VARCHAR(30),
    kyc_status     VARCHAR(50) DEFAULT 'PENDING',
    created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at     TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ============================================================
-- PAYMENTS SCHEMA
-- ============================================================
CREATE TABLE IF NOT EXISTS payments.payments (
    id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id         UUID NOT NULL,
    reference       VARCHAR(100) UNIQUE NOT NULL,
    amount          NUMERIC(20, 4) NOT NULL CHECK (amount > 0),
    currency        VARCHAR(10) NOT NULL CHECK (currency IN ('NGN','USD','GBP','EUR')),
    method          VARCHAR(50) NOT NULL CHECK (method IN ('card','bank_transfer','wallet')),
    status          VARCHAR(50) NOT NULL DEFAULT 'PENDING' CHECK (status IN ('PENDING','PROCESSING','COMPLETED','FAILED','CANCELLED')),
    idempotency_key VARCHAR(255),
    metadata        JSONB,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (user_id, idempotency_key)
);
CREATE INDEX IF NOT EXISTS idx_payments_user_id ON payments.payments(user_id);
CREATE INDEX IF NOT EXISTS idx_payments_status ON payments.payments(status);
CREATE INDEX IF NOT EXISTS idx_payments_created_at ON payments.payments(created_at);

-- ============================================================
-- TRANSACTIONS SCHEMA
-- ============================================================
CREATE TABLE IF NOT EXISTS transactions.transactions (
    id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id         UUID NOT NULL,
    payment_id      UUID,
    reference       VARCHAR(100) UNIQUE NOT NULL,
    amount          NUMERIC(20, 4) NOT NULL,
    currency        VARCHAR(10) NOT NULL,
    type            VARCHAR(50) NOT NULL,
    status          VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    idempotency_key VARCHAR(255),
    metadata        JSONB,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (user_id, idempotency_key)
);
CREATE INDEX IF NOT EXISTS idx_transactions_user_id ON transactions.transactions(user_id);
CREATE INDEX IF NOT EXISTS idx_transactions_payment_id ON transactions.transactions(payment_id);

-- ============================================================
-- LEDGER SCHEMA
-- ============================================================
CREATE TABLE IF NOT EXISTS ledger.accounts (
    id             UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    account_number VARCHAR(50) UNIQUE NOT NULL,
    account_type   VARCHAR(50) NOT NULL CHECK (account_type IN ('ASSET','LIABILITY','EQUITY','REVENUE','EXPENSE')),
    currency       VARCHAR(10) NOT NULL,
    balance        NUMERIC(20, 4) NOT NULL DEFAULT 0,
    status         VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    owner_id       UUID,
    created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at     TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS ledger.entries (
    id             UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    account_id     UUID NOT NULL REFERENCES ledger.accounts(id),
    reference      VARCHAR(100) NOT NULL,
    entry_type     VARCHAR(10) NOT NULL CHECK (entry_type IN ('DEBIT','CREDIT')),
    amount         NUMERIC(20, 4) NOT NULL CHECK (amount > 0),
    balance_after  NUMERIC(20, 4) NOT NULL,
    description    TEXT,
    idempotency_key VARCHAR(255),
    created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_ledger_entries_account ON ledger.entries(account_id);
CREATE INDEX IF NOT EXISTS idx_ledger_entries_reference ON ledger.entries(reference);

-- ============================================================
-- NOTIFICATIONS SCHEMA
-- ============================================================
CREATE TABLE IF NOT EXISTS notifications.notifications (
    id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id         UUID NOT NULL,
    channel         VARCHAR(20) NOT NULL CHECK (channel IN ('EMAIL','SMS','PUSH')),
    status          VARCHAR(20) NOT NULL DEFAULT 'PENDING' CHECK (status IN ('PENDING','SENT','FAILED')),
    provider        VARCHAR(50),
    recipient       VARCHAR(255) NOT NULL,
    subject         VARCHAR(500),
    body            TEXT NOT NULL,
    idempotency_key VARCHAR(255),
    metadata        JSONB,
    sent_at         TIMESTAMPTZ,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (user_id, idempotency_key)
);
CREATE INDEX IF NOT EXISTS idx_notifications_user_id ON notifications.notifications(user_id);

-- ============================================================
-- FRAUD SCHEMA
-- ============================================================
CREATE TABLE IF NOT EXISTS fraud.assessments (
    id             UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    transaction_id UUID NOT NULL UNIQUE,
    user_id        UUID NOT NULL,
    risk_score     INTEGER NOT NULL CHECK (risk_score BETWEEN 0 AND 100),
    risk_level     VARCHAR(20) NOT NULL,
    decision       VARCHAR(20) NOT NULL CHECK (decision IN ('ALLOW','REVIEW','BLOCK')),
    signals        JSONB,
    created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_fraud_user_id ON fraud.assessments(user_id);
CREATE INDEX IF NOT EXISTS idx_fraud_decision ON fraud.assessments(decision);

-- ============================================================
-- AUDIT SCHEMA
-- ============================================================
CREATE TABLE IF NOT EXISTS audit.logs (
    id             UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    event_type     VARCHAR(50) NOT NULL,
    action         VARCHAR(200) NOT NULL,
    actor_id       UUID,
    actor_type     VARCHAR(50) NOT NULL DEFAULT 'SYSTEM',
    service        VARCHAR(100) NOT NULL,
    resource_type  VARCHAR(100),
    resource_id    VARCHAR(200),
    status         VARCHAR(20) NOT NULL DEFAULT 'SUCCESS',
    ip_address     INET,
    user_agent     TEXT,
    metadata       JSONB,
    created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_audit_event_type ON audit.logs(event_type);
CREATE INDEX IF NOT EXISTS idx_audit_actor_id ON audit.logs(actor_id);
CREATE INDEX IF NOT EXISTS idx_audit_service ON audit.logs(service);
CREATE INDEX IF NOT EXISTS idx_audit_resource ON audit.logs(resource_type, resource_id);
CREATE INDEX IF NOT EXISTS idx_audit_created_at ON audit.logs(created_at);
