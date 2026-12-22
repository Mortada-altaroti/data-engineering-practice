# Data dictionary


### Table: customers

| Column | Data Type | Constraints |
|---|---|---|
| customer_id | INT | PRIMARY KEY |
| first_name | VARCHAR(50) | NOT NULL |
| last_name | VARCHAR(50) | Nullable |
| email | VARCHAR(100) | UNIQUE, NOT NULL |
| gender | VARCHAR(50) | CHECK (Man, Female), Nullable |

### Table: products

| Column | Data Type | Constraints |
|---|---|---|
| product_id | INT | PRIMARY KEY |
| brand | VARCHAR(50) | NOT NULL |
| category | VARCHAR(50) | NOT NULL |
| product_name | VARCHAR(50) | NOT NULL |
| stock | INT | CHECK (stock >= 0), NOT NULL |
| price | NUMERIC(10,2) | CHECK (price >= 0), NOT NULL |

### Table: orders

| Column | Data Type | Constraints |
|---|---|---|
| order_id | INT | PRIMARY KEY |
| customer_id | INT | FOREIGN KEY, NOT NULL |
| product_id | INT | FOREIGN KEY, NOT NULL |
| qty | INT | CHECK (qty > 0), NOT NULL |
| order_date | TIMESTAMP | NOT NULL |
| delivery_date | TIMESTAMP | Nullable, Table-level CHECK |
| order_status | VARCHAR(50) | CHECK (Cancelled, Pending, Delivered), NOT NULL |

Table-level CHECK: `delivery_date >= order_date`.
