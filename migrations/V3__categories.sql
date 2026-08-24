-- V3__categories.sql
-- Creates the category hierarchy

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    parent_id INTEGER REFERENCES categories(id) ON DELETE RESTRICT,
    UNIQUE (name, parent_id)
);

INSERT INTO categories (name, parent_id) VALUES
('Electronics', NULL);

INSERT INTO categories (name, parent_id)
SELECT 'Computers', id
FROM categories
WHERE name = 'Electronics';

INSERT INTO categories (name, parent_id)
SELECT 'Phones', id
FROM categories
WHERE name = 'Electronics';

INSERT INTO categories (name, parent_id)
SELECT 'Laptops', id
FROM categories
WHERE name = 'Computers';