-- Start a fresh MySQL connection for each file.
USE sakila;

-- 1. Pivot G and PG counts into one row
-- Other ratings contribute zero.
SELECT SUM(CASE WHEN rating='G' THEN 1 ELSE 0 END) g,SUM(CASE WHEN rating='PG' THEN 1 ELSE 0 END) pg
FROM film;

-- 2. Extract the city from a JSON document as text
-- JSON strings have quotes until unquoted.
SELECT JSON_UNQUOTE(JSON_EXTRACT('{"city":"York"}','$.city')) AS city;

-- 3. Calculate subtotal payments by store staff and customer
-- The first grouping column defines the subtotal level.
SELECT staff_id,customer_id,GROUPING(customer_id) subtotal,SUM(amount) v
FROM payment
GROUP BY staff_id,customer_id WITH ROLLUP;

-- 4. Expand two line objects and sum quantities
-- Typed extraction permits numeric arithmetic.
SELECT SUM(j.qty) units
FROM JSON_TABLE('[{"q":2},{"q":3}]','$[*]' COLUMNS(qty INT PATH '$.q')) j;
