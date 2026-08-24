# Category Hierarchy Results

## Query Used

The query in `category_tree_query.sql` uses a recursive CTE with a root query and a recursive child query:

```sql
WITH RECURSIVE category_tree AS (
    SELECT id, name, parent_id, 0 AS level, name::TEXT AS path
    FROM categories
    WHERE parent_id IS NULL
    UNION ALL
    SELECT c.id, c.name, c.parent_id, ct.level + 1,
           ct.path || ' > ' || c.name
    FROM categories AS c
    JOIN category_tree AS ct ON c.parent_id = ct.id
)
SELECT id, repeat('  ', level) || name AS category, level, path
FROM category_tree
ORDER BY path;
```

## Hierarchy Output

```text
Electronics
  Computers
    Laptops
  Phones
```

The query also returns `level` values of 0, 1, 2, and 1 respectively, plus a path such as `Electronics > Computers > Laptops`.

## How Recursive CTEs Work

The anchor member selects root categories whose `parent_id` is NULL. PostgreSQL then repeatedly evaluates the recursive member, joining each category to the rows already found by matching `parent_id` to the parent `id`. Each pass adds one level and extends the path. Recursion stops when no further children are found. The final SELECT formats indentation with `repeat` and orders the paths for a stable tree display.
