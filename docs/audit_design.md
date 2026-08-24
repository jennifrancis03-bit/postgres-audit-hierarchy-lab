# Audit Logging Design

## How It Works

The `audit_log` table stores the affected table (`tbl`), operation (`op`), old row, new row, database user, and timestamp. The `audit()` PL/pgSQL trigger function uses `TG_TABLE_NAME` and `TG_OP` to identify the event, converts available transition rows with `to_jsonb`, and inserts one audit record. UPDATE has both transition rows; INSERT has only `NEW`; DELETE has only `OLD`.

The `trg_audit` trigger runs once for every INSERT, UPDATE, or DELETE on `students`, after the row operation succeeds. Returning `COALESCE(NEW, OLD)` satisfies the trigger contract for all three operations.

## Why Triggers Are Useful

Triggers enforce logging at the database boundary. Changes made by an application, an administrator, or a maintenance script follow the same capture path, so audit behavior does not depend on every caller implementing logging correctly.

## Why JSONB Is Useful

JSONB preserves a complete row snapshot without requiring a separate audit column for every application field. It supports PostgreSQL operators such as `->>` for extracting values, remains flexible as the source table evolves, and can be indexed when audit searches require it. The tradeoff is that JSONB is less strongly typed than dedicated columns, so frequently queried audit attributes may merit additional indexes or generated columns.
