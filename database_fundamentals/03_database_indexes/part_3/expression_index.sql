-- Expression Index: case-insensitive product-name lookup.
CREATE INDEX idx_products_lower_prodduct_name
ON products (LOWER(product_name));

SELECT *
FROM products
WHERE LOWER(product_name) = 'laptop';

-- Expression Index: calculated inventory value.
-- Uses the valid parenthesized expression from the student's topic assessment.
CREATE INDEX idx_producs_total
ON products ((price * stock));

SELECT *
FROM products
WHERE price * stock > 10000;
