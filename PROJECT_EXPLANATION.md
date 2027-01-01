# Project explanation and interview notes

## Objective
Create a relational database for retail transactions and use SQL to produce insights about sales, products and customers.

## Problem statement
A retailer needs reliable answers about revenue, best-selling products, monthly trends and high-value customers. These questions require relationships across multiple tables and correct handling of order status.

## Solution
Four tables model customers, products, orders and order_items. Primary keys identify rows; foreign keys connect them. Queries join tables, filter completed orders, aggregate quantity × unit price and rank results.

## ER relationships
- One customer can place many orders.
- One order contains multiple order items.
- One product can appear in many order items.
- `order_items` resolves the many-to-many relationship between orders and products.

## Query explanation
1. Total revenue joins orders to line items, filters completed orders and sums quantity × unit price.
2. Category revenue joins products, groups by category and sorts by revenue.
3. Monthly revenue uses SQLite `strftime('%Y-%m', order_date)`.
4. Top products groups line items by product and sorts by revenue.
5. Customer spend totals completed spend per customer.
6. CTE calculates customer spend, then compares each customer with the average.
7. `RANK()` ranks products inside categories while preserving each product row.
8. A CTE calculates order totals and selects orders above average value.
9. Status summary counts completed, cancelled and pending orders.
10. LEFT JOIN finds customers with no completed orders.

## Important concepts
- Primary key: unique row identifier.
- Foreign key: references a key in another table.
- INNER JOIN: returns matching rows in both tables.
- LEFT JOIN: preserves every left-table row, with NULL for missing right-side matches.
- GROUP BY: creates groups for aggregate calculations.
- CTE: named temporary result set declared with WITH.
- Window function: calculates across related rows while retaining individual rows.
- WHERE filters rows before grouping; HAVING filters groups after aggregation.

## Result
The sample data supports revenue totals, category and monthly breakdowns, top-product analysis, customer-spend comparisons, product ranking, order-status counts and inactive-customer identification. Results are calculated by SQL, not hardcoded.

## Interview Q&A

**1. Why this project?**  
It demonstrates practical SQL by turning retail transactions into insights about revenue, products and customers.

**2. Why four tables?**  
They separate customer, product, order-header and order-line information, reducing repetition and modelling relationships.

**3. Why is order_items needed?**  
An order can contain many products and a product can occur in many orders. This table represents that many-to-many relationship and stores quantity and the sale price per line.

**4. Primary key vs foreign key?**  
A primary key uniquely identifies a row. A foreign key references a key in another table and helps maintain referential integrity.

**5. Why filter Completed orders?**  
Cancelled and pending orders are not realized revenue under the project's business definition.

**6. WHERE vs HAVING?**  
WHERE filters individual rows before grouping. HAVING filters grouped results after GROUP BY.

**7. INNER JOIN vs LEFT JOIN?**  
INNER JOIN returns matching rows. LEFT JOIN returns every left-table row and matching right-table rows, with NULL when no match exists.

**8. What is a CTE?**  
A Common Table Expression is a named temporary result set declared with WITH, making complex queries easier to read.

**9. What is a window function?**  
It calculates across related rows while preserving individual rows. I used RANK to rank products within categories.

**10. RANK vs DENSE_RANK vs ROW_NUMBER?**  
RANK gives tied rows the same rank and leaves gaps. DENSE_RANK gives ties the same rank without gaps. ROW_NUMBER assigns a unique sequence.

**11. How is revenue calculated?**  
For each order item, quantity is multiplied by unit price. The values are summed for completed orders.

**12. What is normalization?**  
It organizes data to reduce duplication and update anomalies. Customer and product details are stored once and referenced by IDs.

**13. Why store unit_price in order_items too?**  
It preserves the price charged at the time of the order. The catalog price can change later, but historical transaction prices should remain stable.

**14. What would you improve?**  
Add discounts, tax, returns/refunds, indexes, larger realistic data and a dashboard.
