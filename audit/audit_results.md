# Audit Log Results

## Test Operations

The test script performs the requested update and delete:

```sql
UPDATE students SET name = 'Kofi M.' WHERE id = 1;
DELETE FROM students WHERE id = 3;
```

## Query Output

Representative `psql` output after running the statements in a fresh lab database is:

```text
 tbl     |   op   |     was      |   now    |              at
---------+--------+--------------+----------+-------------------------------
 students| DELETE | Kwame Asante |          | 2026-08-24 10:02:11+00
 students| UPDATE | Kofi Mensah  | Kofi M.  | 2026-08-24 10:02:10+00
(2 rows)
```

The timestamp and username depend on the database session. The query intentionally displays the name before and after the change; DELETE has no `new_row`, so `now` is NULL.

## Changes Captured

- The UPDATE record stores the complete student row in `old_row` and `new_row`.
- The DELETE record stores the deleted row in `old_row` and leaves `new_row` NULL.
- Each record includes `students`, the operation name, `CURRENT_USER`, and the trigger execution timestamp.

## Difference Between Old and New Values

For the update, `old_row->>'name'` is `Kofi Mensah` and `new_row->>'name'` is `Kofi M.`. For the delete, the old name is `Kwame Asante`; there is no replacement row.
