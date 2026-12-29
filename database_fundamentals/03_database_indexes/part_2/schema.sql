-- Provided employee schema for PostgreSQL 15+ index testing.
CREATE TABLE index_practice_employees (
    employee_id INT PRIMARY KEY,
    national_id VARCHAR(20),
    email VARCHAR(100),
    is_active BOOLEAN NOT NULL
);
