# Category Hierarchy Design

## Adjacency List

The `categories` table stores one category per row. `parent_id` points to the parent row, while a NULL parent identifies a root:

```text
Electronics
├── Computers
│   └── Laptops
└── Phones
```

This adjacency-list model is simple to insert and update, and it supports trees of arbitrary depth without storing a fixed number of parent columns.

## Self-Referencing Foreign Key

```sql
parent_id INTEGER REFERENCES categories(id) ON DELETE RESTRICT
```

The foreign key prevents a category from referencing a nonexistent parent. `ON DELETE RESTRICT` prevents deleting a parent while children still depend on it.

## Recursive CTE Traversal

`category_tree_query.sql` begins with root rows in its anchor member. Its recursive member joins each child to a previously discovered parent and increments `level`. The query carries a text `path` so output can be ordered and displayed as a readable tree. PostgreSQL repeats the recursive member until it finds no additional descendants.
