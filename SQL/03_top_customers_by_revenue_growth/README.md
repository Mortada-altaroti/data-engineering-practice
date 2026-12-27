# SQL Project 03 — Top Customers by Revenue Growth

## Business question
Identify the top three customers per Brazilian state by revenue growth from 2017 to 2018 using the Olist e-commerce dataset.

## Requirements
- Include delivered orders only; use product prices excluding freight.
- Include customers with orders in both years in the same state.
- Calculate yearly revenue and positive growth percentage, rounded to two decimals.
- Exclude zero baseline revenue because percentage growth is undefined.
- Rank customers within each state and return the top three, sorted by state and rank.

## Output columns
`customer_state`, `customer_unique_id`, `revenue_2017`, `revenue_2018`, `revenue_growth_percentage`, `customer_rank`.

## Approaches
The original solution aggregates by customer, state and year, separates the years and joins the aggregates. The alternative, developed with assistant guidance, uses conditional aggregation to avoid that extra join. Both rank by rounded growth; ties have no explicit secondary ordering.

## Files
- `solution.sql`: original student approach with final confirmed correction.
- `optimized_solution.sql`: conditional aggregation alternative.
- `output.csv`: exported original result (52 rows).
- `performance/`: original exported execution plans and comparison report.

## How to run
Use PostgreSQL with the Olist `customers`, `orders`, and `order_items` tables. Execute either SQL file. Prefix the query with `EXPLAIN ANALYZE` to inspect its execution plan.

## Skills
CTEs, joins, aggregation, CASE WHEN, HAVING, NULLIF, window functions and execution plan analysis.

See [performance comparison](performance/performance_comparison.md) for the recorded benchmark and limitations.
