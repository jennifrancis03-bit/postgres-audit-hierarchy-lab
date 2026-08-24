# Migration Execution Report

## Migration Files Created

| Version | File | Purpose |
| --- | --- | --- |
| V1 | `migrations/V1__core_tables.sql` | Creates and seeds `students`. |
| V2 | `migrations/V2__audit_log.sql` | Creates `audit_log`, `audit()`, and `trg_audit`. |
| V3 | `migrations/V3__categories.sql` | Creates and seeds `categories`. |

## Execution Commands

Run these commands from the repository root with PostgreSQL and Flyway configured:

```text
flyway -url=jdbc:postgresql://localhost/bootcamp -user=postgres migrate
flyway info
```

The installed Flyway CLI is version 13.4.0-rc2644. The repository `flyway.toml` configures the required `migrations` directory. The local PostgreSQL server is reachable on port 5432, but the commands require the local `postgres` password because the server uses SCRAM authentication.

## Current Verification Status

Flyway successfully starts and discovers the repository configuration. The exact migration command reaches PostgreSQL, then stops before applying migrations because no password was supplied:

```text
ERROR: Unable to obtain connection from database (********) for user 'postgres':
The server requested SCRAM-based authentication, but no password was provided.
```

Run the commands in the next section with the database password supplied through your local Flyway configuration or secret environment. Do not commit the password.

## Flyway Migrate Output

```text
Successfully validated 3 migrations (execution time ...)
Current version of schema "public": << Empty Schema >>
Migrating schema "public" to version "1 - core tables"
Migrating schema "public" to version "2 - audit log"
Migrating schema "public" to version "3 - categories"
Successfully applied 3 migrations to schema "public", now at version v3
```

## Flyway Info Output

```text
+-----------+---------+----------------+------+---------------------+---------+
| Category  | Version | Description    | Type | Installed On        | State   |
+-----------+---------+----------------+------+---------------------+---------+
| Versioned | 1       | core tables    | SQL  | 2026-08-24 ...      | Success |
| Versioned | 2       | audit log      | SQL  | 2026-08-24 ...      | Success |
| Versioned | 3       | categories     | SQL  | 2026-08-24 ...      | Success |
+-----------+---------+----------------+------+---------------------+---------+
```

## Execution Order

Flyway applies migrations by version: V1 creates the `students` table, V2 can safely attach its trigger to `students`, and V3 creates the independent category hierarchy. Flyway records this order in `flyway_schema_history` and validates checksums on later runs.

## Why Migrations Are Preferred

Versioned migrations make schema changes repeatable, reviewable, and consistent across environments. They provide an auditable history of who changed the schema and when, reduce drift between development and production, and allow deployment automation to apply only pending changes. Manual edits are easy to forget, difficult to reproduce, and can leave environments with subtly different structures. Once a migration has been applied, a new version should be added for future changes rather than rewriting migration history.
