-- user_creation.sql
-- Application user assigned to the app_write role

CREATE USER api
LOGIN PASSWORD 'strong-secret'
IN ROLE app_write;