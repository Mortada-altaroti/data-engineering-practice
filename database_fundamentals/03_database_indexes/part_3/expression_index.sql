-- Expression Index: case-insensitive product-name lookup.
CREATE INDEX idx_products_lower_product_name
ON products (LOWER(product_name));

SELECT *
FROM products
WHERE LOWER(product_name) = 'laptop';

-- Expression Index: calculated inventory value.
-- Index the calculated inventory value.
CREATE INDEX idx_products_total
ON products ((price * stock));

SELECT *
FROM products
WHERE price * stock > 10000;
