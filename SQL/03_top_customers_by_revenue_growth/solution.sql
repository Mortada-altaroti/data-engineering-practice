WITH A AS (
    SELECT customer_state, customer_unique_id,
        EXTRACT(YEAR FROM order_purchase_timestamp) AS year,
        SUM(price) AS revenue
    FROM customers
    INNER JOIN orders USING (customer_id)
    INNER JOIN order_items USING (order_id)
    WHERE order_status = 'delivered'
        AND EXTRACT(YEAR FROM order_purchase_timestamp) IN (2017, 2018)
    GROUP BY 1, 2, 3
), B AS (
    SELECT customer_state, customer_unique_id, revenue AS revenue_2017
    FROM A WHERE year = 2017
), C AS (
    SELECT customer_state, customer_unique_id, revenue AS revenue_2018
    FROM A WHERE year = 2018
), D AS (
    SELECT customer_state, customer_unique_id, revenue_2017, revenue_2018,
        ROUND(((revenue_2018 - revenue_2017) /
            NULLIF(revenue_2017, 0)) * 100, 2) AS revenue_growth_percentage
    FROM B INNER JOIN C USING (customer_unique_id, customer_state)
    WHERE revenue_2018 > revenue_2017 AND revenue_2017 > 0
), E AS (
    SELECT customer_state, customer_unique_id, revenue_2017, revenue_2018,
        revenue_growth_percentage,
        ROW_NUMBER() OVER (PARTITION BY customer_state
            ORDER BY revenue_growth_percentage DESC) AS customer_rank
    FROM D
)
SELECT customer_state, customer_unique_id, revenue_2017, revenue_2018,
    revenue_growth_percentage, customer_rank
FROM E
WHERE customer_rank <= 3
ORDER BY customer_state, customer_rank;
