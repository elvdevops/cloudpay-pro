ALTER TABLE users
ADD COLUMN IF NOT EXISTS first_name VARCHAR(100);

ALTER TABLE users
ADD COLUMN IF NOT EXISTS last_name VARCHAR(100);

ALTER TABLE users
ADD COLUMN IF NOT EXISTS phone_number VARCHAR(30);

ALTER TABLE users
ADD COLUMN IF NOT EXISTS date_of_birth DATE;

ALTER TABLE users
ADD COLUMN IF NOT EXISTS address TEXT;

ALTER TABLE users
ADD COLUMN IF NOT EXISTS city VARCHAR(100);

ALTER TABLE users
ADD COLUMN IF NOT EXISTS state VARCHAR(100);

ALTER TABLE users
ADD COLUMN IF NOT EXISTS country VARCHAR(100);

ALTER TABLE users
ADD COLUMN IF NOT EXISTS kyc_status VARCHAR(30)
DEFAULT 'pending';

ALTER TABLE users
ADD COLUMN IF NOT EXISTS account_status VARCHAR(30)
DEFAULT 'active';

ALTER TABLE users
ADD CONSTRAINT users_kyc_status_check
CHECK (
    kyc_status IN (
        'pending',
        'verified',
        'rejected'
    )
);

ALTER TABLE users
ADD CONSTRAINT users_account_status_check
CHECK (
    account_status IN (
        'active',
        'suspended',
        'closed'
    )
);
