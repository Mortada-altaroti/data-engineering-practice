# Top 3 Product Categories by State

## Business Question

Find the top three product categories by total revenue
in each Brazilian state.

## Requirements

- Include delivered orders only.
- Include categories with at least 50 distinct orders
  within each state.
- Exclude products with missing category names.

## Expected Output

| Column | Description |
|---|---|
| customer_state | Customer's state |
| product_category_name | Product category |
| total_revenue | Total product revenue |
| total_orders | Number of distinct orders |
| category_rank | Category rank within each state |

Sort the results by state and category rank in
ascending order.

## Tools

- PostgreSQL
- pgAdmin 4

## SQL Skills

- Common Table Expressions (CTEs)
- INNER JOIN
- Aggregate Functions
- COUNT DISTINCT
- GROUP BY
- HAVING
- Window Functions (ROW_NUMBER)

## Solution and Results

- [SQL Solution](solution.sql)
- [Query Results](output.csv)