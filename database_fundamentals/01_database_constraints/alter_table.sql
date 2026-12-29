-- PostgreSQL ALTER TABLE examples; prerequisite tables are required.
ALTER TABLE employees
ADD PRIMARY KEY (employee_id);


ALTER TABLE employees
ADD UNIQUE(email);


ALTER TABLE employees
ADD COLUMN department_id INT;


ALTER TABLE transactions
ALTER COLUMN amount TYPE NUMERIC(12,2);

ALTER TABLE employees
ALTER COLUMN salary TYPE NUMERIC(12,2);


ALTER TABLE employees
RENAME COLUMN employee_name TO full_name;


ALTER TABLE employees
ALTER COLUMN salary SET NOT NULL;
