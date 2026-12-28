-- Partial Index: order dates for pending orders only.
-- Student's final assessment solution.
CREATE INDEX inx_orders_cust_order_date_statue
ON orders (order_date)
WHERE order_status = 'Pending';

-- Student's original query; it does not specify a date range.
SELECT order_date
FROM orders
WHERE order_status = 'Pending';

-- Partial Index: customer IDs for unpaid invoices only.
-- The table name was corrected from invoice to invoices during review.
CREATE INDEX indx_invoices_payment_status
ON invoices (customer_id)
WHERE payment_status = 'Unpaid';
