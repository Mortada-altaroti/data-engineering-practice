# Database Indexes — Part 2

## Overview
Practice enforcing business rules with PostgreSQL unique indexes and interpreting query execution plans. Employee data is synthetic.

## Tasks

1. **Create a unique index:** enforce unique national IDs while allowing multiple NULL values by default.
2. **Test the unique index:** insert a unique ID, a duplicate ID and two NULL IDs; verify acceptance and rejection.
3. **Change the NULL policy:** drop the original index, attempt NULLS NOT DISTINCT, resolve the existing duplicate NULL using UPDATE, and retry index creation.
4. **Test NULLS NOT DISTINCT:** reject another NULL and a duplicate ID; accept a new unique ID.
5. **Create a partial unique index:** enforce email uniqueness only among active employees.
6. **Test the partial index:** verify duplicate active emails are rejected and inactive employees may share emails.
7. **Read execution plans:** use EXPLAIN and EXPLAIN ANALYZE on a separate customer-ranking query in the Olist database.

## Results

| Test group | Accepted | Rejected | Total |
|---|---:|---:|---:|
| Standard unique index | 3 | 1 | 4 |
| NULLS NOT DISTINCT | 1 | 2 | 3 |
| Partial unique index | 4 | 1 | 5 |
| Total | 8 | 4 | 12 |

All 12 reported outcomes matched expectations. These are integrity tests, not performance benchmarks.

## How to run

Use PostgreSQL 15 or later and pgAdmin 4 in a fresh practice database. Run `schema.sql` (instructor-provided setup), then the numbered scripts in order, executing statements individually. Some statements intentionally fail; do not run the entire exercise as one transaction. The UPDATE was completed after syntax guidance. See [test results](test_results.md) for details. The [execution plan exercise](explain/execution_plan_notes.md) requires a separate Olist database.

## Skills

PostgreSQL, unique indexes, NULL handling, partial indexes, integrity testing, SQLSTATE 23505, execution-plan interpretation and index trade-offs.

## Evidence and limitations

Results are documented from the practice report; the formatted scripts have not been rerun for this package. The original full execution plan and screenshots are not included. No measured before/after performance improvement is claimed.
