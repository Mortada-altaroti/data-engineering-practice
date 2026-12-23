-- Training schema supplied by the instructor. PostgreSQL 15+.
CREATE TABLE index_practice_employees (
    employee_id INT PRIMARY KEY,
    national_id VARCHAR(20),
    email VARCHAR(100),
    is_active BOOLEAN NOT NULL
);
