-- Run individually after 02. Employee 8 is expected to fail (23505).
CREATE UNIQUE INDEX idx_email
ON index_practice_employees (email)
WHERE is_active = TRUE;

INSERT INTO index_practice_employees
VALUES (8, '1004', 'a@test.com', TRUE);

INSERT INTO index_practice_employees
VALUES (9, '1005', 'a@test.com', FALSE);

INSERT INTO index_practice_employees
VALUES (10, '1006', 'a@test.com', FALSE);

INSERT INTO index_practice_employees
VALUES (11, '1007', 'h@test.com', TRUE);

INSERT INTO index_practice_employees
VALUES (12, '1008', 'h@test.com', FALSE);
