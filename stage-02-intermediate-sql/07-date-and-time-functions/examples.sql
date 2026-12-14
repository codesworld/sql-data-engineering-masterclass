-- Start a fresh MySQL connection for each file.
USE northwind;

-- 1. Inspect source coverage
-- Choose dates supported by the source.
SELECT MIN(order_date),MAX(order_date),COUNT(order_date)
FROM orders;

-- 2. Calculate a promised date seven days after ordering
-- Calendar days include weekends.
SELECT id,order_date,DATE_ADD(order_date,INTERVAL 7 DAY) AS due_date
FROM orders
ORDER BY id;
