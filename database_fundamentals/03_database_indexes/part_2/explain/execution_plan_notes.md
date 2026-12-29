# Execution plan analysis

The customer-ranking query was analyzed with EXPLAIN and EXPLAIN ANALYZE on 22 December 2026. It uses CTEs, joins, aggregation and ROW_NUMBER to rank customers by average order value within each state.

## Reported observations

The available execution plan notes identify Incremental Sort, Parallel Sequential Scans, Parallel Hash Join, GroupAggregate, Gather Merge, and WindowAgg. The full original execution plan is unavailable.

| Metric | Reported value |
|---|---|
| Root node | Incremental Sort |
| Startup cost | 18597.98 |
| Total cost | 37205.69 |
| Estimated rows | 31028 |
| Actual rows | Unverified; conflicting records |
| Actual time | 1142.521–1430.916 ms |
| Planning time | 94.672 ms |
| Execution time | 1458.732 ms |
| Root loops | 1 |

Values are based on recorded observations and have not been independently verified against raw execution output. Existing indexes are unknown.

## Lessons

- Estimated cost is expressed in planner cost units, not milliseconds or measured resource consumption.
- EXPLAIN ANALYZE executes the query and reports measured timing and row counts.
- ANALYZE updates table statistics; it does not guarantee a faster plan.
- Index selection depends on workload, selectivity, write overhead and business requirements.

No before-and-after indexing benchmark was performed. The SQL file includes the original EXPLAIN query and an EXPLAIN ANALYZE version prepared from the same query. prepared from the original query.
