-- Run each test separately in order with autocommit enabled.
-- Expected failures are intentional.
-- Test 01: expected Accepted
INSERT INTO customers
VALUES (1, 'MORTADA', 'AA', 'ail@GMAIL.COM', 'Man');


-- Test 02: expected Rejected
INSERT INTO customers
VALUES (1, 'ALIADA', '', 'il@GMAIL.COM', 'Man');


-- Test 03: expected Rejected
INSERT INTO customers
VALUES (2, 'MOHAMED', 'ALI', 'ail@GMAIL.COM', 'Man');


-- Test 04: expected Rejected
INSERT INTO customers
VALUES (4, NULL, 'ALI', 'JJJl@GMAIL.COM', 'Female');


-- Test 05: expected Accepted
INSERT INTO products
VALUES (1, 'AAA', 'AAB', 'AAC', 50, 15.99);


-- Test 06: expected Rejected
INSERT INTO products
VALUES (2, 'AAA', 'AAB', 'AAC', 50, -15.99);


-- Test 07: expected Rejected
INSERT INTO products
VALUES (3, 'ABA', 'ABB', 'ABC', 50, NULL);


-- Test 08: expected Rejected
INSERT INTO orders
VALUES (
    1, 10, 1, 1,
    '2026-12-20 10:00:00',
    '2026-12-22 14:30:00',
    'Pending'
);


-- Test 09: expected Rejected
INSERT INTO orders
VALUES (
    1, 1, 1, 0,
    '2026-12-20 10:00:00',
    '2026-12-22 14:30:00',
    'Pending'
);


-- Test 10: expected Accepted
INSERT INTO orders
VALUES (
    1, 1, 1, 2,
    '2026-12-20 10:00:00',
    NULL,
    'Pending'
);


-- Test 11: expected Rejected
INSERT INTO orders
VALUES (
    2, 1, 1, 2,
    '2026-12-20 10:00:00',
    '2026-12-10 10:00:00',
    'Pending'
);


-- Test 12: expected Rejected
INSERT INTO orders
VALUES (
    3, 1, 1, 2,
    '2026-12-20 10:00:00',
    '2026-12-25 10:00:00',
    'Processing'
);
