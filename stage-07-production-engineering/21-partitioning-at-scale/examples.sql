-- Start a fresh MySQL connection for each file.
USE northwind;

-- 1. Inspect physical order table partitions
-- A NULL partition name indicates an unpartitioned table.
SELECT partition_name,partition_method
FROM information_schema.partitions
WHERE table_schema='northwind' AND table_name='orders';

-- 2. Estimate monthly volumes before choosing boundaries
-- Look for disproportionate months.
SELECT DATE_FORMAT(order_date,'%Y-%m') m,COUNT(*) n
FROM orders
GROUP BY m
ORDER BY n DESC,m;
