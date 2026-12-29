-- Composite Index: customer and order date
CREATE INDEX inx_orders_cust_order_date
ON orders (customer_id, order_date);

-- This query uses a bounded date range.
SELECT *
FROM orders
WHERE customer_id = 4 AND order_date BETWEEN '2025-11-20' AND '2025-11-27';

-- Composite index on store ID and sale date.
CREATE INDEX inx_sales_store_sale_date
ON sales (store_id, sale_date);
