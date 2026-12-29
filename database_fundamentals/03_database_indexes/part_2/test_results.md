# Integrity test results

Reported pgAdmin results, 23 December 2026. All data is synthetic.

| Employee ID | Index policy | Expected | Reported | SQLSTATE | Reason | pgAdmin time (ms) |
|---:|---|---|---|---|---|---:|
| 1 | Default | Accepted | Accepted | — | Unique ID | 81 |
| 2 | Default | Rejected | Rejected | 23505 | Duplicate ID 1001 | — |
| 3 | Default | Accepted | Accepted | — | NULL allowed | 75 |
| 4 | Default | Accepted | Accepted | — | Multiple NULLs allowed | 70 |
| 5 | NULLS NOT DISTINCT | Rejected | Rejected | 23505 | Duplicate NULL | — |
| 6 | NULLS NOT DISTINCT | Rejected | Rejected | 23505 | Duplicate ID 1002 | — |
| 7 | NULLS NOT DISTINCT | Accepted | Accepted | — | Unique ID | 157 |
| 8 | Partial | Rejected | Rejected | 23505 | Duplicate active email | — |
| 9 | Partial | Accepted | Accepted | — | Inactive employee | 78 |
| 10 | Partial | Accepted | Accepted | — | Inactive duplicate email | 73 |
| 11 | Partial | Accepted | Accepted | — | Unique active email | 88 |
| 12 | Partial | Accepted | Accepted | — | Inactive shared email | 72 |

**Total:** 12 tests, 8 accepted, 4 rejected; all matched expectations.

The standard unique index creation took 71 ms, and the partial unique index creation took 75 ms. The test records indicate that the initial NULLS NOT DISTINCT index creation failed, followed by a successful retry. The original creation messages are unavailable. These timings represent individual pgAdmin operations, not performance benchmarks.
