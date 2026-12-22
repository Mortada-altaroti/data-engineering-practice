CREATE TABLE customers(
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE NOT NULL,
    gender VARCHAR(50) CHECK (gender IN ('Man','Female'))
);

CREATE TABLE products(
    product_id INT PRIMARY KEY,
    brand VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL,
    product_name VARCHAR(50) NOT NULL,
    stock INT CHECK (stock >= 0) NOT NULL,
    price NUMERIC(10,2) CHECK (price >= 0) NOT NULL
);

CREATE TABLE orders(
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    qty INT CHECK (qty > 0) NOT NULL,
    order_date TIMESTAMP NOT NULL,
    delivery_date TIMESTAMP,
    order_status VARCHAR(50) CHECK(order_status IN ('Cancelled', 'Pending', 'Delivered')) NOT NULL,
    CHECK (delivery_date >= order_date)
);
