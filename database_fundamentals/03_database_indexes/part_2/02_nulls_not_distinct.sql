-- Run individually after 01. First CREATE is expected to fail due to duplicate NULLs.
-- Resolve the synthetic data conflict, then retry. Employees 5 and 6 must fail.
-- If using an explicit transaction, roll back the failed statement before continuing.
DROP INDEX idx_practice_employees_national_id;

CREATE UNIQUE INDEX idx_practice_employees_unique_national_id
ON index_practice_employees (national_id)
NULLS NOT DISTINCT;

UPDATE index_practice_employees
SET national_id = '1002'
WHERE employee_id = 3;

CREATE UNIQUE INDEX idx_practice_employees_unique_national_id
ON index_practice_employees (national_id)
NULLS NOT DISTINCT;

INSERT INTO index_practice_employees
VALUES (5, NULL, 'e@test.com', TRUE);

INSERT INTO index_practice_employees
VALUES (6, '1002', 'f@test.com', TRUE);

INSERT INTO index_practice_employees
VALUES (7, '1003', 'g@test.com', TRUE);
