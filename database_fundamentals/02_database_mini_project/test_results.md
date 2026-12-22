# Integrity test results

Reported execution: 12/12 matched expectations; 3 accepted and 9 rejected.

| Test | Constraint | Expected | Actual | Match |
|---|---|---|---|---|
| 01 | Valid Customer | Accepted | Accepted | Yes |
| 02 | PRIMARY KEY | Rejected | Rejected | Yes |
| 03 | UNIQUE | Rejected | Rejected | Yes |
| 04 | NOT NULL | Rejected | Rejected | Yes |
| 05 | Valid Product | Accepted | Accepted | Yes |
| 06 | CHECK | Rejected | Rejected | Yes |
| 07 | NOT NULL | Rejected | Rejected | Yes |
| 08 | FOREIGN KEY | Rejected | Rejected | Yes |
| 09 | CHECK | Rejected | Rejected | Yes |
| 10 | Nullable Delivery Date | Accepted | Accepted | Yes |
| 11 | Table-level CHECK | Rejected | Rejected | Yes |
| 12 | CHECK | Rejected | Rejected | Yes |

Original SQLSTATE retained for test 02: `23505` (duplicate primary key). Other rejection codes were not retained. Results are reported from the study archive, not independently rerun.
