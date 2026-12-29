-- Partial Index: order dates for pending orders only.
CREATE INDEX idx_orders_pending_order_date
ON orders (order_date)
WHERE order_status = 'Pending';

-- Retrieve pending orders within a specified date range.
SELECT *
FROM orders
WHERE order_status = 'Pending' AND order_date BETWEEN '2025-11-20' AND '2025-11-27';

-- Partial Index: customer IDs for unpaid invoices only.
CREATE INDEX indx_invoices_payment_status
ON invoices (customer_id)
WHERE payment_status = 'Unpaid';
