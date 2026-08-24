-- category_tree_query.sql
-- Display the complete category hierarchy using a recursive CTE

WITH RECURSIVE category_tree AS (
    -- Start with the root categories
    SELECT
        id,
        name,
        parent_id,
        0 AS level,
        name::TEXT AS path
    FROM categories
    WHERE parent_id IS NULL

    UNION ALL

    -- Find child categories
    SELECT
        c.id,
        c.name,
        c.parent_id,
        ct.level + 1,
        ct.path || ' > ' || c.name
    FROM categories c
    JOIN category_tree ct
        ON c.parent_id = ct.id
)
SELECT
    id,
    repeat('  ', level) || name AS category,
    level,
    path
FROM category_tree
ORDER BY path;
