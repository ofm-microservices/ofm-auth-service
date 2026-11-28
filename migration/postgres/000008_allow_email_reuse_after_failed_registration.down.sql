DROP INDEX IF EXISTS auth_credentials_email_active_uq;

ALTER TABLE auth_credentials
    ADD CONSTRAINT auth_credentials_email_key UNIQUE (email);
