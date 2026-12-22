-- Application 01: Create an index on product name
CREATE INDEX idx_product_sproduct_name
ON products (product_name);

-- Application 02: Create an index on price
CREATE INDEX idx_product_price
ON products (price);

-- Application 03: Drop the price index
DROP INDEX idx_product_price;

-- Application 04: Create a B-Tree index on order date
CREATE INDEX idx_orders_order_date
ON orders USING BTREE (order_date);
