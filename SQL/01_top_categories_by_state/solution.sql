WITH category_revenue AS (
    SELECT
        customer_state,
        product_category_name,
        SUM(price) AS total_revenue,
        COUNT(DISTINCT order_id) AS total_orders
    FROM customers
    INNER JOIN orders
        USING (customer_id)
    INNER JOIN order_items
        USING (order_id)
    INNER JOIN products
        USING (product_id)
    WHERE order_status = 'delivered'
        AND product_category_name IS NOT NULL
    GROUP BY customer_state, product_category_name
    HAVING COUNT(DISTINCT order_id) >= 50
),

ranked_categories AS (
    SELECT
        customer_state,
        product_category_name,
        total_revenue,
        total_orders,
        ROW_NUMBER() OVER (
            PARTITION BY customer_state
            ORDER BY total_revenue DESC
        ) AS category_rank
    FROM category_revenue
)

SELECT
    customer_state,
    product_category_name,
    total_revenue,
    total_orders,
    category_rank
FROM ranked_categories
WHERE category_rank <= 3
ORDER BY customer_state, category_rank;