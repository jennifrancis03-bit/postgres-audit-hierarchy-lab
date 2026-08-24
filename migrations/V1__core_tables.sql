CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO students (name, email) VALUES
('Kofi Mensah', 'kofi@example.com'),
('Ama Boateng', 'ama@example.com'),
('Kwame Asante', 'kwame@example.com');