CREATE TABLE IF NOT EXISTS categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    parent_id INTEGER REFERENCES categories(id) ON DELETE RESTRICT,
    UNIQUE (name, parent_id)
);

-- Sample hierarchy
INSERT INTO categories (name, parent_id)
SELECT 'Electronics', NULL
WHERE NOT EXISTS (
    SELECT 1 FROM categories WHERE name = 'Electronics' AND parent_id IS NULL
);

INSERT INTO categories (name, parent_id)
SELECT 'Computers', id
FROM categories
WHERE name = 'Electronics'
    AND parent_id IS NULL
    AND NOT EXISTS (
            SELECT 1 FROM categories c2 WHERE c2.name = 'Computers' AND c2.parent_id = categories.id
    );

INSERT INTO categories (name, parent_id)
SELECT 'Phones', id
FROM categories
WHERE name = 'Electronics'
    AND parent_id IS NULL
    AND NOT EXISTS (
            SELECT 1 FROM categories c2 WHERE c2.name = 'Phones' AND c2.parent_id = categories.id
    );

INSERT INTO categories (name, parent_id)
SELECT 'Laptops', id
FROM categories
WHERE name = 'Computers'
    AND NOT EXISTS (
            SELECT 1 FROM categories c2 WHERE c2.name = 'Laptops' AND c2.parent_id = categories.id
    );