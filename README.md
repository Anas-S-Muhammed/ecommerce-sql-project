# E-Commerce SQL Project

A PostgreSQL relational database project that models the core data behind an e-commerce store and demonstrates SQL-based exploration of customers, products, orders, and order items.

## Value proposition

This repository is a compact example of relational data modeling for a transactional domain. It connects customer activity to orders and line items, then supports practical questions such as product filtering, category counts, category revenue, and customer spend.

## Overview

The project contains a readable schema definition and a PostgreSQL dump with sample records. The design separates the main entities into four tables:

- **`customers`** stores customer identifiers, names, email addresses, and creation timestamps.
- **`products`** stores product names, categories, prices, and creation timestamps.
- **`orders`** stores customer ownership, order status, and order timestamps.
- **`order_items`** stores the products and quantities associated with each order, together with the line-item price.

Primary keys identify rows, and foreign keys connect orders to customers and order items to both orders and products. The included dump contains sample data for 8 customers, 25 products, 5 orders, and 8 order items.

## Features demonstrated

- Relational modeling for a basic e-commerce domain.
- PostgreSQL `SERIAL` identifiers, timestamps, numeric prices, and a unique customer email in `schema.sql`.
- Primary-key and foreign-key relationships across the four core tables.
- Basic retrieval with `SELECT`.
- Filtering products by price with `WHERE`.
- Sorting and limiting results with `ORDER BY` and `LIMIT`.
- Category-level counts with `GROUP BY`.
- Multi-table joins for category revenue and customer spending analysis.
- A PostgreSQL dump (`ecommerce_db.sql`) that can recreate the stored sample dataset.

## Tech stack

- **PostgreSQL** for the relational database.
- **SQL** for schema definition, data inspection, and analytical queries.
- **pgAdmin** or another PostgreSQL client can be used to execute the scripts interactively, as indicated by the original project documentation.

## Repository structure

```text
.
├── ecommerce_db.sql  # PostgreSQL dump containing schema, sample data, and constraints
├── schema.sql        # Compact CREATE TABLE definitions
├── seed.sql          # Query examples for inspection and analysis
├── queries.sql       # Lists tables in the public schema
└── README.md         # Project documentation
```

## Data model

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : appears_in

    CUSTOMERS {
        int customer_id PK
        text c_name
        text email
        timestamp created_at
    }
    PRODUCTS {
        int p_id PK
        text p_name
        text p_category
        numeric p_price
        timestamp created_at
    }
    ORDERS {
        int order_id PK
        int customer_id FK
        text status
        timestamp created_at
    }
    ORDER_ITEMS {
        int order_item_id PK
        int order_id FK
        int product_id FK
        int quantity
        numeric price
    }
```

## Workflow

The evidenced workflow is intentionally simple: define the tables and relationships, load or restore sample records, inspect the public tables, and run analytical queries that aggregate across products, orders, order items, and customers.

```mermaid
flowchart LR
    A[Define schema] --> B[Load sample data or restore dump]
    B --> C[Inspect public tables]
    C --> D[Run filtering and sorting queries]
    D --> E[Aggregate by category]
    E --> F[Join orders and line items]
    F --> G[Calculate category revenue and customer spend]
```

## Setup and usage

### Prerequisites

Install PostgreSQL and ensure the `psql` command is available. You will also need a database in which you can create tables and load data.

### Option 1: Restore the included PostgreSQL dump

`ecommerce_db.sql` is a PostgreSQL dump generated with `pg_dump`. Restore it into an existing database using a PostgreSQL role with permission to create the included schema and tables:

```bash
createdb ecommerce_demo
psql -d ecommerce_demo -f ecommerce_db.sql
```

If your local PostgreSQL setup requires an explicit role or host, pass the usual `psql` connection options, such as `-U <user>` and `-h <host>`.

### Option 2: Create the compact schema

To create the four tables from the hand-written schema file:

```bash
createdb ecommerce_demo
psql -d ecommerce_demo -f schema.sql
```

The repository does not include a separate INSERT-based seed script. `ecommerce_db.sql` is the artifact that contains the sample records. After restoring the dump, execute the query examples with:

```bash
psql -d ecommerce_demo -f seed.sql
psql -d ecommerce_demo -f queries.sql
```

You can also run an individual query interactively:

```bash
psql -d ecommerce_demo
```

Then paste a statement from `seed.sql` or `queries.sql` at the `psql` prompt.

## Analysis and results

The repository includes query examples for listing customers and products, finding products priced above `1000`, returning the three most expensive products, counting products by category, computing revenue per category as `SUM(quantity * price)`, and ranking customers by total spend across customers, orders, and order items.

The project does not include captured query output, charts, benchmarks, tests, or a formal evaluation report. This README therefore describes the available analysis queries rather than claiming measured business results.

### Current status and reproducibility notes

The core schema, PostgreSQL dump, relationships, sample data, and exploratory queries are present. Two source files should be reviewed before treating the query set as a clean automated workflow:

1. `schema.sql` defines the customer name column as `c_name` and the email column as `email`, while the dump uses `c_name` and `c_email`.
2. The final customer-spend query in `seed.sql` references `c.name`, but the schema and dump use `c_name`. That query will need the column reference corrected before it runs against the included schema.

These are documentation-relevant consistency issues in the existing SQL artifacts; they were not changed as part of this README-only update.

## Future improvements

The original project identifies several sensible next steps: add stronger constraints and indexes, introduce payments, shipping, and inventory entities, expand analytical queries with window functions and common table expressions, and connect the database to an API or dashboard. A practical first improvement would be to reconcile schema and query column names, add repeatable validation queries, and document expected outputs before extending the system.

## Scope

This repository is a SQL/database learning project rather than a deployed e-commerce application. It does not currently contain an application server, frontend, package manifest, automated test suite, deployment configuration, or authentication layer.

## License

No license file is included in the repository.

## References

[1]: https://www.postgresql.org/docs/ "PostgreSQL Documentation"
[2]: https://www.postgresql.org/docs/current/app-psql.html "PostgreSQL psql Documentation"
[3]: https://www.postgresql.org/docs/current/backup-dump.html "PostgreSQL Backup and Restore Documentation"

The repository's technical claims above are based on the checked-in files: `schema.sql`, `ecommerce_db.sql`, `seed.sql`, and `queries.sql`. PostgreSQL's database, `psql`, and dump references provide background for the documented commands [1] [2] [3].
