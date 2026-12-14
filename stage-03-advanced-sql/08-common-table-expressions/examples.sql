-- Start a fresh MySQL connection for each file.
USE Chinook;

-- 1. Calculate mean lifetime customer spend
-- Each customer with invoices contributes once.
WITH spend AS (SELECT CustomerId,SUM(Total) v
FROM Invoice
GROUP BY CustomerId) SELECT AVG(v)
FROM spend;

-- 2. Generate integers one through five
-- The seed supplies 1 and the predicate stops after 5.
WITH RECURSIVE seq(n) AS (SELECT 1
UNION ALL SELECT n+1
FROM seq
WHERE n<5) SELECT n
FROM seq
ORDER BY n;
