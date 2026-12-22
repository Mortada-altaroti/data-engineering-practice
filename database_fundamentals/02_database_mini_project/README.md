# E-commerce database — design and integrity testing

A simplified relational database for customers, products and orders. Primary keys identify records, foreign keys enforce relationships, and UNIQUE, NOT NULL and CHECK enforce business rules.

```mermaid
erDiagram
    customers ||--o{ orders : places
    products ||--o{ orders : referenced_by
    customers {
        INT customer_id PK
        VARCHAR first_name
        VARCHAR last_name
        VARCHAR email UK
        VARCHAR gender
    }
    products {
        INT product_id PK
        VARCHAR brand
        VARCHAR category
        VARCHAR product_name
        INT stock
        NUMERIC price
    }
    orders {
        INT order_id PK
        INT customer_id FK
        INT product_id FK
        INT qty
        TIMESTAMP order_date
        TIMESTAMP delivery_date
        VARCHAR order_status
    }
```

## Run instructions
Create the tables using `schema.sql` in an empty practice database. Run the numbered statements in `integrity_tests.sql` individually, in order, with autocommit enabled. Nine statements are intentionally rejected; do not execute all inside one transaction. See [test results](test_results.md) and [data dictionary](data_dictionary.md).

## Scope
Each order references one product. Zero prices and nullable gender are allowed. Stock is not automatically updated, and Delivered does not require a delivery timestamp in this design.
