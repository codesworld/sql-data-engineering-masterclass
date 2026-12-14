-- Start a fresh MySQL connection for each file.
USE northwind;

-- 1. Find missing required customer_id metadata
-- Missing columns cannot be found by filtering only present ones.
SELECT 'missing customer_id' problem
WHERE NOT EXISTS(SELECT 1
FROM information_schema.columns
WHERE table_schema='northwind' AND table_name='orders' AND column_name='customer_id');

-- 2. Expose a stable two-column interface
-- Explicit projection protects readers from unrelated additions.
SELECT id AS order_id,customer_id
FROM orders
ORDER BY id
LIMIT 5;

-- 3. Report orphaned customer references
-- Valid types do not guarantee valid references.
SELECT o.id
FROM orders o
LEFT JOIN customers c ON c.id=o.customer_id
WHERE o.customer_id IS NOT NULL AND c.id IS NULL
ORDER BY o.id;

-- 4. Count missing dates in actual data
-- Metadata and observed completeness answer different questions.
SELECT COUNT(*)-COUNT(order_date) missing
FROM orders;
