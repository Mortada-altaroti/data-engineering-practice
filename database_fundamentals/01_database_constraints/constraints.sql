-- PostgreSQL Database Constraints
-- Examples of primary keys, foreign keys,
-- unique constraints, and composite keys.


-- 1. Primary Key, Unique and NOT NULL

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    barcode VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(100)
);


-- 2. Foreign Key and Referential Integrity

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL
        REFERENCES customers(customer_id)
);


-- 3. Composite UNIQUE Constraint

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    UNIQUE (student_id, course_id)
);


-- 4. Composite Primary Key

CREATE TABLE inventory (
    product_id INT,
    warehouse_id INT,
    PRIMARY KEY (product_id, warehouse_id)
);ٍ