# Retail Sales Analysis & Business Intelligence System

A relational SQL project that models retail transactions and answers business questions about revenue, products, customers and monthly performance.

## Problem statement
Retail teams need to know which products and categories generate revenue, how sales change over time and which customers contribute most. Structured tables and analytical SQL queries turn raw transactions into insights.

## Objectives
- Design a relational schema with primary and foreign keys.
- Store customers, products, orders and order line items.
- Calculate revenue using completed orders.
- Analyze category, product, customer and monthly performance.
- Demonstrate joins, GROUP BY, subqueries, CTEs and window functions.

## Technology
SQLite. `strftime()` is used for monthly grouping.

## Create and load the database
Run from this folder:
```bash
python -c "import sqlite3; c=sqlite3.connect('retail.db'); c.executescript(open('schema.sql').read()); c.executescript(open('sample_data.sql').read()); c.commit(); print('Database ready')"
```
Open `retail.db` in DB Browser for SQLite or SQLiteStudio, then execute `analysis_queries.sql`.

## ER diagram
```mermaid
erDiagram
 CUSTOMERS ||--o{ ORDERS : places
 ORDERS ||--|{ ORDER_ITEMS : contains
 PRODUCTS ||--o{ ORDER_ITEMS : appears_in
```

## Query flow
```mermaid
flowchart TD
 A[Business questions] --> B[Relational schema]
 B --> C[(SQLite database)]
 D[Sample data] --> C
 C --> E[JOIN and aggregation queries]
 E --> F[Business insights]
```

## Files
- `schema.sql` creates four tables and constraints.
- `sample_data.sql` inserts sample data.
- `analysis_queries.sql` contains ten commented analytical queries.

## Definitions
Line revenue = quantity × unit price. Total revenue includes only Completed orders. Customer spend is the sum of completed order line revenue.

## Future improvements
Add discounts, tax, returns/refunds, indexes, larger data, a dashboard and query-performance analysis.

## Key Business Insights
The SQL analysis produced the following findings:

- Total revenue from completed orders: 18,964
- Highest revenue category: Electronics (11,583)
- Home category revenue: 5,391
- Stationery category revenue: 1,990
- Top product by revenue: Keyboard (5,196)
- Highest-spending customer: Aarav Sharma (6,688)

## SQL Concepts Demonstrated
- SELECT, WHERE and ORDER BY
- Aggregate functions: COUNT, SUM, AVG, MIN and MAX
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Subqueries and correlated subqueries
- Common Table Expressions (CTEs)
- Window functions: ROW_NUMBER, RANK and DENSE_RANK
- Monthly sales analysis using SQLite date functions
