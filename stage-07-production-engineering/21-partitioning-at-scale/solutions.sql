-- Start a fresh MySQL connection for each file.
USE northwind;

-- 1. Inspect a date range plan
-- An unpartitioned table provides the baseline.
EXPLAIN SELECT id
FROM orders
WHERE order_date>='2006-04-01' AND order_date<'2006-05-01';

-- 2. Model four hash buckets using customer ID modulo four
-- A distribution model does not physically partition data.
SELECT MOD(customer_id,4) bucket,COUNT(*) n
FROM orders
GROUP BY bucket
ORDER BY bucket;

-- 3. Find the busiest customer
-- A hot key can overload a worker.
SELECT customer_id,COUNT(*) n
FROM orders
GROUP BY customer_id
ORDER BY n DESC,customer_id
LIMIT 1;

-- 4. Report missing partition dates
-- Route missing dates explicitly.
SELECT id
FROM orders
WHERE order_date IS NULL
ORDER BY id;
