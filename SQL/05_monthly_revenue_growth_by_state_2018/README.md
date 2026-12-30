# Top Monthly Revenue Growth by State — 2018

## Overview
This PostgreSQL analysis identifies the top three qualifying months by month-over-month revenue growth for each customer state in 2018.

## Business Requirements
- Include only delivered orders from 2018.
- Require at least 100 distinct delivered orders in the current month.
- Require revenue growth of at least 10% versus the immediately preceding calendar month, with both months in 2018.
- Rank qualifying months within each state by unrounded growth in descending order, breaking ties by earlier month.
- Display growth rounded to two decimal places and return up to three qualifying months per state.

## Approach
1. Join customers, orders, and order_items and aggregate delivered orders and item prices at the state-month level.
2. Use LAG to retrieve prior revenue and the prior available month for each state.
3. Calculate the growth percentage and filter only after computing the previous-month values.
4. Check that the months are consecutive; rank qualifying months using ROW_NUMBER.
5. Select the top three per state and round the displayed growth percentage.

Revenue is calculated as the sum of item prices, excluding other amounts such as freight. Growth calculation assumes nonzero previous-month revenue.

## Output
| Column | Description |
|---|---|
| customer_state | Customer state |
| month | Current calendar month in 2018 |
| total_orders | Distinct delivered orders in that month |
| monthly_revenue | Current month item revenue |
| previous_month_revenue | Previous calendar month item revenue |
| revenue_growth_pct | Month-over-month revenue growth (%) |
| growth_rank | Growth rank within the customer state |

## Results
The exported results contain 20 rows across 9 states. The maximum displayed growth is 75.42%. Every exported row has at least 100 distinct orders and at least 10% growth.

## SQL Skills
- Multi-table joins and aggregation
- CTEs
- LAG and ROW_NUMBER window functions
- Month-over-month comparisons
- Calendar continuity checks, ranking and filtering

## How to Run
Execute the SQL file in PostgreSQL with the customers, orders, and order_items tables available. The source database is not included. The results CSV contains the exported query output.

## Author
Mortada Altaroti
