# PostgreSQL Audit, Hierarchy, and Safe Migrations Lab

## Project Overview

This project demonstrates four production-oriented PostgreSQL practices:

- Trigger-based audit logging for student changes
- Adjacency-list category hierarchies and recursive CTE queries
- Ordered, version-controlled Flyway migrations
- Least-privilege roles for read-only and read-write application access

## Objectives

The lab captures INSERT, UPDATE, and DELETE activity as JSONB, models a category tree, applies the schema reproducibly, and separates database permissions by responsibility.

## Repository Structure

```text
migrations/  Flyway schema migrations V1 through V3
flyway.toml  Flyway configuration for the migrations directory
audit/       Audit table, trigger, test statements, and results
hierarchy/   Category table, recursive query, and results
security/    Roles, application user, and security notes
docs/        Design documentation, migration report, and reflection
```

## Migration Workflow

From the project root, configure the PostgreSQL connection and run:

```text
flyway -url=jdbc:postgresql://localhost/bootcamp -user=postgres migrate
flyway info
```

The repository `flyway.toml` points Flyway at `filesystem:./migrations`. Flyway applies V1 core tables, V2 audit objects, and V3 categories in version order. PostgreSQL authentication may additionally require setting the password through your local secret manager or Flyway environment configuration.

## Audit Logging Workflow

Run `migrations/V1__core_tables.sql`, then `audit/audit_trigger.sql` (or the V2 migration). Execute `audit/audit_test.sql` to update student 1, delete student 3, and query the resulting audit trail. The trigger stores old and new row images as JSONB.

## Security Summary

`app_read` receives connection, schema usage, and SELECT permissions. `app_write` receives those permissions plus INSERT, UPDATE, DELETE, and sequence access. The `api` login is assigned to `app_write`; applications should use this restricted role instead of `postgres`.

See the design and results documents for SQL and captured output.

## Submission

After publishing this project, submit:

```text
https://github.com/your-username/postgres-audit-hierarchy-lab
```

Replace `your-username` with the GitHub account that owns the repository.
