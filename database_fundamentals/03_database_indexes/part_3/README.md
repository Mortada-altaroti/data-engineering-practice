# PostgreSQL Indexes — Part 3 (A)

## Overview

This module extends the Database Indexes study project with three PostgreSQL indexing techniques: composite, partial, and expression indexes. It documents SQL exercises completed during a guided assessment, based on common order, invoice, sales, and product lookup scenarios.

## Index Types

| Index type | Use case | Design |
| --- | --- | --- |
| Composite | Retrieve orders for a customer by date | `(customer_id, order_date)` |
| Partial | Look up pending orders or unpaid invoices | Index only rows matching a status predicate |
| Expression | Search normalized names or computed inventory values | `LOWER(product_name)` and `(price * stock)` |

## Files

- `composite_index.sql`: multicolumn indexes and an example order search.
- `partial_index.sql`: filtered indexes on pending orders and unpaid invoices.
- `expression_index.sql`: function-based and arithmetic expression indexes.

## Key Concepts

- Column order matters for multicolumn B-tree indexes; leading-column predicates often make searches more efficient.
- A partial index is eligible when the query predicates imply the index predicate.
- An expression index is useful for matching query expressions; functions in index definitions must be immutable.
- Indexes impose storage and maintenance costs, and the planner may choose not to use them.

## How to Use

Open the relevant SQL file in pgAdmin 4 and run individual statements against a PostgreSQL database with the corresponding tables and columns:

| Table | Required columns |
| --- | --- |
| orders | customer_id, order_date, order_status |
| sales | store_id, sale_date |
| invoices | customer_id, payment_status |
| products | product_name, price, stock |

These scripts are practice examples; they do not include a database or dataset. Check for existing indexes before running a statement.

## Validation Status

The index definitions were reviewed against the assessment scenarios. Minor syntax and table-name corrections from the review are identified in the SQL comments. The examples have not been executed against a live database for this documentation.

No before/after EXPLAIN ANALYZE experiments were performed, and no execution times or performance improvements are claimed. Actual performance depends on the dataset, query predicates, statistics, and planner decisions.

## Technologies

PostgreSQL, SQL, pgAdmin 4.
