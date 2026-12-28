-- SQL Practice | Day 15
-- Top 3 customers by total spending in each state in 2018.
-- Include customers with at least 3 distinct delivered orders.
-- Database: PostgreSQL

WITH X AS (
    SELECT
        customer_state,
        customer_unique_id,
        COUNT(DISTINCT order_id) AS total_orders,
        SUM(price) AS total_spending
    FROM customers
    INNER JOIN orders USING (customer_id)
    INNER JOIN order_items USING (order_id)
    WHERE EXTRACT(YEAR FROM order_purchase_timestamp) = 2018
        AND order_status = 'delivered'
    GROUP BY 1, 2
    HAVING COUNT(DISTINCT order_id) >= 3
),
Y AS (
    SELECT
        customer_state,
        customer_unique_id,
        total_orders,
        total_spending,
        ROW_NUMBER() OVER (
            PARTITION BY customer_state
            ORDER BY total_spending DESC
        ) AS customer_rank
    FROM X
)
SELECT
    customer_state,
    customer_unique_id,
    total_orders,
    total_spending,
    customer_rank
FROM Y
WHERE customer_rank <= 3
ORDER BY customer_state, customer_rank;
