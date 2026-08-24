-- roles_and_permissions.sql
-- Least-privilege database roles

-- Read-only role
CREATE ROLE app_read;

-- Read-write role
CREATE ROLE app_write;

-- Allow connection to the database
GRANT CONNECT ON DATABASE bootcamp TO app_read;
GRANT CONNECT ON DATABASE bootcamp TO app_write;

-- Allow access to the public schema
GRANT USAGE ON SCHEMA public TO app_read;
GRANT USAGE ON SCHEMA public TO app_write;

-- Read-only permissions
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read;

-- Read-write permissions
GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES IN SCHEMA public
TO app_write;

-- Allow app_write to use sequences created by SERIAL/BIGSERIAL columns
GRANT USAGE, SELECT
ON ALL SEQUENCES IN SCHEMA public
TO app_write;

-- Preserve the same access model for objects created in future migrations.
ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT SELECT ON TABLES TO app_read;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO app_write;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT USAGE, SELECT ON SEQUENCES TO app_write;