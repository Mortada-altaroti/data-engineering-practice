WITH A AS (
    SELECT customer_state, customer_unique_id,
        SUM(CASE WHEN EXTRACT(YEAR FROM order_purchase_timestamp) = 2017
            THEN price ELSE 0 END) AS revenue_2017,
        SUM(CASE WHEN EXTRACT(YEAR FROM order_purchase_timestamp) = 2018
            THEN price ELSE 0 END) AS revenue_2018
    FROM customers
    INNER JOIN orders USING (customer_id)
    INNER JOIN order_items USING (order_id)
    WHERE order_status = 'delivered'
        AND EXTRACT(YEAR FROM order_purchase_timestamp) IN (2017, 2018)
    GROUP BY 1, 2
    HAVING COUNT(DISTINCT EXTRACT(YEAR FROM order_purchase_timestamp)) = 2
), B AS (
    SELECT customer_state, customer_unique_id, revenue_2017, revenue_2018,
        ROUND(((revenue_2018 - revenue_2017) /
            NULLIF(revenue_2017, 0)) * 100, 2) AS revenue_growth_percentage
    FROM A
    WHERE revenue_2018 > revenue_2017 AND revenue_2017 > 0
), C AS (
    SELECT customer_state, customer_unique_id, revenue_2017, revenue_2018,
        revenue_growth_percentage,
        ROW_NUMBER() OVER (PARTITION BY customer_state
            ORDER BY revenue_growth_percentage DESC) AS customer_rank
    FROM B
)
SELECT customer_state, customer_unique_id, revenue_2017, revenue_2018,
    revenue_growth_percentage, customer_rank
FROM C
WHERE customer_rank <= 3
ORDER BY customer_state, customer_rank;
