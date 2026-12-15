-- Week 3: Business analysis queries
USE week3_retail_analysis;

-- 1. View all customers
SELECT * FROM customers;

-- 2. Find completed orders
SELECT order_id, customer_id, order_date
FROM orders
WHERE order_status = 'Completed'
ORDER BY order_date DESC;

-- 3. List the unique countries represented by customers
SELECT DISTINCT country
FROM customers
ORDER BY country;

-- 4. Count orders by status
SELECT order_status, COUNT(*) AS order_count
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;

-- 5. Calculate revenue by order.
-- This query includes completed orders only.
SELECT
    o.order_id,
    o.order_date,
    SUM(oi.quantity * oi.unit_price) AS order_revenue
FROM orders AS o
JOIN order_items AS oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY o.order_id, o.order_date
ORDER BY order_revenue DESC;

-- 6. Total revenue and completed order count
SELECT
    SUM(oi.quantity * oi.unit_price) AS total_revenue,
    COUNT(DISTINCT o.order_id) AS completed_orders
FROM orders AS o
JOIN order_items AS oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed';

-- 7. Revenue by country (JOIN across customers, orders, and items)
SELECT
    c.country,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM customers AS c
JOIN orders AS o ON c.customer_id = o.customer_id
JOIN order_items AS oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY c.country
ORDER BY revenue DESC;

-- 8. Top products by revenue
SELECT
    p.product_name,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM products AS p
JOIN order_items AS oi ON p.product_id = oi.product_id
JOIN orders AS o ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC;

-- 9. Top customers by completed-order spending
SELECT
    c.customer_name,
    c.country,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers AS c
JOIN orders AS o ON c.customer_id = o.customer_id
JOIN order_items AS oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY c.customer_id, c.customer_name, c.country
ORDER BY total_spent DESC
LIMIT 5;

-- 10. Monthly revenue
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    SUM(oi.quantity * oi.unit_price) AS monthly_revenue
FROM orders AS o
JOIN order_items AS oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;

-- 11. Orders that are not completed
SELECT order_id, order_date, order_status
FROM orders
WHERE order_status <> 'Completed'
ORDER BY order_date;
