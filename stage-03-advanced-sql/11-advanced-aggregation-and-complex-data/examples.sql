-- Start a fresh MySQL connection for each file.
USE sakila;

-- 1. Report film counts including a grand total
-- The grand total has is_total equal to one.
SELECT rating,GROUPING(rating) AS is_total,COUNT(*) n
FROM film
GROUP BY rating WITH ROLLUP;

-- 2. Expand an array into integers
-- The wildcard emits one row per element.
SELECT j.id
FROM JSON_TABLE('[3,7]','$[*]' COLUMNS(id INT PATH '$')) j
ORDER BY j.id;
