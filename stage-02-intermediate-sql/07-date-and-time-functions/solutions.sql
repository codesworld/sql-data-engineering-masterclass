-- Start a fresh MySQL connection for each file.
USE northwind;

-- 1. Count orders per calendar month
-- Include year to separate January across years.
SELECT DATE_FORMAT(order_date,'%Y-%m') AS period,COUNT(*) AS n
FROM orders
GROUP BY period
ORDER BY period;

-- 2. List orders placed in April 2006
-- The upper bound excludes midnight on May 1.
SELECT id,order_date
FROM orders
WHERE order_date>='2006-04-01' AND order_date<'2006-05-01'
ORDER BY order_date,id;

-- 3. Compare elapsed hours with dates crossed for a two-minute midnight interval
-- One calendar boundary and zero complete hours are consistent.
SELECT DATEDIFF('2025-01-02 00:01','2025-01-01 23:59') AS days,TIMESTAMPDIFF(HOUR,'2025-01-01 23:59','2025-01-02 00:01') AS hours;

-- 4. Find orders shipped before placement
-- Missing shipment dates require a separate completeness rule.
SELECT id
FROM orders
WHERE shipped_date<order_date
ORDER BY id;
