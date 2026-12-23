-- Separate Olist database required.
-- Original EXPLAIN query, formatted with a terminator.
EXPLAIN
WITH X AS (SELECT 
	customer_state,
	customer_unique_id,
	COUNT(DISTINCT order_id) AS total_orders,
	SUM(price) AS total_spending,
	ROUND((SUM(price) / COUNT(DISTINCT order_id)),2) AS average_order_value
FROM customers
INNER JOIN orders
	USING (customer_id)
INNER JOIN order_items
	USING(order_id)
WHERE order_status = 'delivered'
GROUP BY 1, 2
HAVING COUNT(DISTINCT order_id) >= 3),

Y AS (SELECT 
	customer_state,
	customer_unique_id,
	total_orders,
	total_spending,
	average_order_value,
	ROW_NUMBER() OVER(PARTITION BY customer_state ORDER BY average_order_value DESC) AS customer_rank
FROM X)

SELECT 
	customer_state,
	customer_unique_id,
	total_orders,
	total_spending,
	average_order_value,
	customer_rank
FROM Y
WHERE customer_rank <= 3
ORDER BY customer_state, customer_rank;

-- EXPLAIN ANALYZE version reconstructed from the same query.
EXPLAIN ANALYZE
WITH X AS (SELECT 
	customer_state,
	customer_unique_id,
	COUNT(DISTINCT order_id) AS total_orders,
	SUM(price) AS total_spending,
	ROUND((SUM(price) / COUNT(DISTINCT order_id)),2) AS average_order_value
FROM customers
INNER JOIN orders
	USING (customer_id)
INNER JOIN order_items
	USING(order_id)
WHERE order_status = 'delivered'
GROUP BY 1, 2
HAVING COUNT(DISTINCT order_id) >= 3),

Y AS(SELECT 
	customer_state,
	customer_unique_id,
	total_orders,
	total_spending,
	average_order_value,
	ROW_NUMBER() OVER(PARTITION BY customer_state ORDER BY average_order_value DESC) AS customer_rank
FROM X)

SELECT 
	customer_state,
	customer_unique_id,
	total_orders,
	total_spending,
	average_order_value,
	customer_rank
FROM Y
WHERE customer_rank <= 3
ORDER BY customer_state, customer_rank;
