# Top Customers by Average Order Value

## Problem Statement

Using the Olist dataset, identify the top 3 customers in each Brazilian state based on their average order value (AOV).

## Requirements

- Include only delivered orders.
- Include customers with at least 3 distinct orders within each state.
- Calculate total spending using product prices, excluding freight costs.
- Calculate average order value as total spending divided by the number of distinct orders.
- Identify customers using customer_unique_id.
- Rank customers within each state by average order value in descending order.
- Return a maximum of 3 customers per state.
- Sort the results by customer state and customer rank.

## Required Output Columns

- customer_state
- customer_unique_id
- total_orders
- total_spending
- average_order_value
- customer_rank

## Skills Used

- INNER JOIN
- Common Table Expressions (CTEs)
- Aggregate Functions
- COUNT DISTINCT
- GROUP BY
- HAVING
- Window Functions
- ROW_NUMBER
- PARTITION BY
- Data Granularity
- Average Order Value (AOV) Calculation

## Key Learning Outcomes

- Understanding the difference between COUNT and COUNT DISTINCT.
- Understanding the difference between customer_id and customer_unique_id.
- Understanding the impact of one-to-many relationships on aggregation.
- Calculating average order value at the correct data granularity.

## Tools

- PostgreSQL
- pgAdmin 4
