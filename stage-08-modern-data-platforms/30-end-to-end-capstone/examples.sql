-- Start a fresh MySQL connection for each file.
USE northwind;

-- 1. Inspect line quantity and unit price coverage
-- Missing price requires a policy before arithmetic.
SELECT COUNT(*) n,COUNT(quantity) q,COUNT(unit_price) p
FROM order_details;

-- 2. Calculate gross line value by order
-- Gross excludes discounts, tax and freight.
SELECT order_id,SUM(quantity*unit_price) gross
FROM order_details
GROUP BY order_id
ORDER BY order_id;
