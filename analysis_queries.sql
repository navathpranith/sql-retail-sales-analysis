-- 1. Total revenue from completed orders
SELECT ROUND(SUM(oi.quantity * oi.unit_price),2) AS total_revenue
FROM orders o JOIN order_items oi ON o.order_id=oi.order_id
WHERE o.status='Completed';

-- 2. Revenue by product category
SELECT p.category, ROUND(SUM(oi.quantity*oi.unit_price),2) AS revenue
FROM orders o JOIN order_items oi ON o.order_id=oi.order_id
JOIN products p ON oi.product_id=p.product_id
WHERE o.status='Completed'
GROUP BY p.category ORDER BY revenue DESC;

-- 3. Monthly revenue
SELECT strftime('%Y-%m',o.order_date) AS sales_month,
       ROUND(SUM(oi.quantity*oi.unit_price),2) AS revenue
FROM orders o JOIN order_items oi ON o.order_id=oi.order_id
WHERE o.status='Completed'
GROUP BY strftime('%Y-%m',o.order_date) ORDER BY sales_month;

-- 4. Top five products by revenue
SELECT p.product_name, SUM(oi.quantity) AS units_sold,
       ROUND(SUM(oi.quantity*oi.unit_price),2) AS revenue
FROM orders o JOIN order_items oi ON o.order_id=oi.order_id
JOIN products p ON oi.product_id=p.product_id
WHERE o.status='Completed'
GROUP BY p.product_id,p.product_name ORDER BY revenue DESC LIMIT 5;

-- 5. Customer lifetime spend
SELECT c.customer_id,c.customer_name,
       ROUND(SUM(oi.quantity*oi.unit_price),2) AS lifetime_spend
FROM customers c JOIN orders o ON c.customer_id=o.customer_id
JOIN order_items oi ON o.order_id=oi.order_id
WHERE o.status='Completed'
GROUP BY c.customer_id,c.customer_name ORDER BY lifetime_spend DESC;

-- 6. Customers spending above the average (CTE)
WITH customer_spend AS (
 SELECT c.customer_id,c.customer_name,
        SUM(oi.quantity*oi.unit_price) AS spend
 FROM customers c JOIN orders o ON c.customer_id=o.customer_id
 JOIN order_items oi ON o.order_id=oi.order_id
 WHERE o.status='Completed'
 GROUP BY c.customer_id,c.customer_name
)
SELECT customer_name,ROUND(spend,2) AS spend
FROM customer_spend
WHERE spend>(SELECT AVG(spend) FROM customer_spend)
ORDER BY spend DESC;

-- 7. Rank products inside each category (window function)
WITH product_revenue AS (
 SELECT p.product_id,p.product_name,p.category,
        SUM(oi.quantity*oi.unit_price) AS revenue
 FROM products p JOIN order_items oi ON p.product_id=oi.product_id
 JOIN orders o ON o.order_id=oi.order_id
 WHERE o.status='Completed'
 GROUP BY p.product_id,p.product_name,p.category
)
SELECT product_name,category,ROUND(revenue,2) AS revenue,
       RANK() OVER(PARTITION BY category ORDER BY revenue DESC) AS category_rank
FROM product_revenue;

-- 8. Completed orders whose value is above the average order value
WITH order_totals AS (
 SELECT o.order_id,SUM(oi.quantity*oi.unit_price) AS order_value
 FROM orders o JOIN order_items oi ON o.order_id=oi.order_id
 WHERE o.status='Completed' GROUP BY o.order_id
)
SELECT order_id,ROUND(order_value,2) AS order_value
FROM order_totals
WHERE order_value>(SELECT AVG(order_value) FROM order_totals);

-- 9. Order count by status
SELECT status,COUNT(*) AS order_count
FROM orders GROUP BY status ORDER BY order_count DESC;

-- 10. Customers with no completed orders
SELECT c.customer_id,c.customer_name
FROM customers c
LEFT JOIN orders o ON c.customer_id=o.customer_id AND o.status='Completed'
WHERE o.order_id IS NULL;


