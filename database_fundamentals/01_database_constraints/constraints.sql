-- Independent written examples; not a sequential runnable script.
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    barcode VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(100)
);


CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL
        REFERENCES customers(customer_id)
);


UNIQUE (student_id, course_id)

PRIMARY KEY (product_id, warehouse_id)
