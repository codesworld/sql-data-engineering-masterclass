-- Start a fresh MySQL connection for each file.
USE northwind;

-- 1. Test unique order IDs
-- A singular test passes with zero returned failures.
SELECT id
FROM orders
GROUP BY id
HAVING COUNT(*)<>1;

-- 2. Test required customer keys
-- Decide whether anonymous orders are legitimate.
SELECT id
FROM orders
WHERE customer_id IS NULL
ORDER BY id;

-- 3. Test order-to-customer relationships
-- The test includes missing keys as failures.
SELECT o.id
FROM orders o
LEFT JOIN customers c ON c.id=o.customer_id
WHERE c.id IS NULL
ORDER BY o.id;

-- 4. Build a daily order mart
-- Late changes may require rebuilding earlier days.
SELECT DATE(order_date) order_day,COUNT(*) n
FROM orders
WHERE order_date IS NOT NULL
GROUP BY order_day
ORDER BY order_day;
