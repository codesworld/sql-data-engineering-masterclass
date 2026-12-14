-- Start a fresh MySQL connection for each file.
USE northwind;

-- 1. Define an order staging projection
-- Stable names isolate upstream naming changes.
SELECT id AS order_id,customer_id,order_date
FROM orders
ORDER BY id
LIMIT 5;

-- 2. Build a customer order mart
-- Document that missing customer IDs are excluded.
SELECT customer_id,COUNT(*) n
FROM orders
WHERE customer_id IS NOT NULL
GROUP BY customer_id
ORDER BY customer_id;
