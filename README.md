# SQL Store Lab

A PostgreSQL practice repository for learning SQL from database creation through advanced querying, procedural logic, and database administration concepts.

## Requirements

- **PostgreSQL** (recommended for full support of procedural objects and extensions)
- **`psql`** or another PostgreSQL-compatible SQL client

## Database Schema

The retail-store dataset models core store entities and transactions:

- **Customers** — Customer profiles and records
- **Vendors** — Supplier and vendor information
- **Products** — Catalog items and attributes
- **Orders** — Customer order headers
- **Order items** — Line items linking orders and products

## Setup & Execution

1. Open PostgreSQL using `psql`:

   ```bash
   psql

## SQL PART
\i 00_CREATE_DB.sql
\c sam_store_db

- Create the tables and load sample data in numeric order:
\i 01_Customers.sql
\i 02_Vendors.sql
\i 03_Products.sql
\i 04_Orders.sql
\i 05_Order_items.sql

## Topics Covered
- Database and table creation
- Data retrieval and sorting
- Filtering and wildcard searches
- Calculated fields
- String, numeric, and date functions
- Aggregate functions and grouping
- Subqueries
- Inner and outer joins
- Union and combined queries
- Inserting, updating, and deleting data
- Views
- Stored procedures and functions
- Transactions
- Cursors
- Constraints and triggers
- Common table expressions (CTEs)
