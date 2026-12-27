# Query Performance Comparison

| Metric | Original | Conditional aggregation |
|---|---:|---:|
| Written CTEs | 5 | 3 |
| Execution time (ms) | 1968.762 | 1542.257 |
| Planning time (ms) | 2.605 | 8.073 |
| Estimated total cost | 9538.06 | 9546.43 |
| Final rows | 52 | 52 |

Observed execution time decreased by 426.505 ms (21.66%). The alternative removes the two CTE scans and the merge join between yearly aggregates. The higher estimated cost did not translate into a longer observed execution time.

## Limitations
One execution per query was recorded; caching, system load and run order were not controlled. Equal row counts do not establish identical result contents. Only the original output was supplied. The SQL files were formatted from the conversation and were not independently executed against PostgreSQL. The exported original output was checked for positive baseline and growth, percentage arithmetic and rank range. The recorded plans are preserved unchanged.
