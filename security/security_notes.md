# Security Notes

## Least Privilege

Least privilege means granting each account only the permissions required for its job. This limits accidental changes and reduces the impact of compromised credentials.

## Why Applications Should Not Use Superusers

A superuser can bypass normal permission checks and modify or remove any database object. If application credentials are exposed, a superuser connection can turn a single application compromise into a complete database compromise. The application instead uses the restricted `api` login through `app_write`.

## Role Differences

`app_read` can connect to `bootcamp`, use the `public` schema, and select from its tables. It cannot insert, update, or delete rows.

`app_write` has the same read permissions plus INSERT, UPDATE, DELETE, and sequence permissions needed by `SERIAL` and `BIGSERIAL` columns. Neither role is granted ownership or superuser privileges.

The script also configures default privileges so objects created later by the migration owner receive the corresponding access model.
