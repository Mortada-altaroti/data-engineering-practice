-- Identify the top three qualifying months by revenue growth in each customer state.
-- Include delivered orders from 2018 and compare consecutive calendar months.
WITH A AS (
    SELECT
        customer_state,
        EXTRACT(MONTH FROM order_purchase_timestamp) AS MONTH,
        COUNT(DISTINCT order_id) AS total_orders,
        SUM(price) AS monthly_revenue
    FROM customers
    INNER JOIN orders USING (customer_id)
    INNER JOIN order_items USING (order_id)
    WHERE order_status = 'delivered'
        AND EXTRACT(YEAR FROM order_purchase_timestamp) = 2018
    GROUP BY 1, 2
    ORDER BY customer_state, MONTH
),
B AS (
    SELECT
        customer_state,
        MONTH,
        total_orders,
        monthly_revenue,
        LAG(monthly_revenue) OVER (
            PARTITION BY customer_state ORDER BY MONTH
        ) AS previous_month_revenue,
        LAG(MONTH) OVER (
            PARTITION BY customer_state ORDER BY MONTH
        ) AS previous_month
    FROM A
),
C AS (
    SELECT
        customer_state,
        MONTH,
        total_orders,
        monthly_revenue,
        previous_month_revenue,
        previous_month,
        ((monthly_revenue - previous_month_revenue)
            / previous_month_revenue) * 100 AS revenue_growth_pct
    FROM B
),
D AS (
    SELECT
        customer_state,
        MONTH,
        total_orders,
        monthly_revenue,
        previous_month_revenue,
        revenue_growth_pct,
        ROW_NUMBER() OVER (
            PARTITION BY customer_state
            ORDER BY revenue_growth_pct DESC, MONTH ASC
        ) AS growth_rank
    FROM C
    WHERE revenue_growth_pct >= 10
        AND total_orders >= 100
        AND MONTH - previous_month = 1
)
SELECT
    customer_state,
    MONTH,
    total_orders,
    monthly_revenue,
    previous_month_revenue,
    ROUND(revenue_growth_pct, 2) AS revenue_growth_pct,
    growth_rank
FROM D
WHERE growth_rank <= 3
ORDER BY customer_state, growth_rank;
