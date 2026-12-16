ALTER TABLE auth_credentials
    DROP CONSTRAINT IF EXISTS auth_credentials_email_key;

CREATE UNIQUE INDEX IF NOT EXISTS auth_credentials_email_active_uq
    ON auth_credentials (email)
    WHERE status <> 'registration_failed';
