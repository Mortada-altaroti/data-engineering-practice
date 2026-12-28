# Top 3 Customers by State — 2018

## Overview
This PostgreSQL project identifies the top three customers by total spending in each customer state in 2018, considering only customers with at least three distinct delivered orders.

## SQL Techniques
- INNER JOIN across customers, orders, and order_items
- Common Table Expressions (CTEs)
- Aggregation with SUM and COUNT(DISTINCT)
- Filtering with WHERE and HAVING
- ROW_NUMBER window function partitioned by customer state

## Output Columns
| Column | Description |
|---|---|
| customer_state | Customer state |
| customer_unique_id | Unique customer identifier |
| total_orders | Number of distinct delivered orders |
| total_spending | Sum of item prices |
| customer_rank | Spending rank within the state |

## Results
The exported query results contain 23 rows across 13 states. Each state has at most three customers, and each included customer has at least three delivered orders.

## Files
- `top_3_customers_by_state_2018.sql`: SQL query.
- `results.csv`: Exported query results.

## How to Run
Execute the SQL file in PostgreSQL with the customers, orders, and order_items tables available. The source database is not included.

## Author
Mortada Altaroti
