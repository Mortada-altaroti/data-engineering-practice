-- Composite Index: customer and order date
-- Student's final assessment index definition.
CREATE INDEX inx_orders_cust_order_date
ON orders (customer_id, order_date);

-- Student's search example; the date literal was corrected during review.
-- This query uses a lower date bound, not a bounded date range.
SELECT *
FROM orders
WHERE customer_id = 4 AND order_date >= DATE '2025-11-20';

-- Additional example from the student's corrected topic assessment.
CREATE INDEX inx_sales_store_sale_date
ON sales (store_id, sale_date);
