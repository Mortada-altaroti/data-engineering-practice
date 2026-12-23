-- Run statements individually. Employee 2 is expected to fail (23505).
CREATE UNIQUE INDEX idx_practice_employees_national_id
ON index_practice_employees (national_id);

INSERT INTO index_practice_employees
VALUES (1, '1001', 'a@test.com', TRUE);

INSERT INTO index_practice_employees
VALUES (2, '1001', 'b@test.com', TRUE);

INSERT INTO index_practice_employees
VALUES (3, NULL, 'b@test.com', TRUE);

INSERT INTO index_practice_employees
VALUES (4, NULL, 'd@test.com', TRUE);
