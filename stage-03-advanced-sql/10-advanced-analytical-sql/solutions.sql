-- Start a fresh MySQL connection for each file.
USE sakila;

-- 1. Count new customers per cohort
-- Each customer enters one cohort.
WITH c AS (SELECT customer_id,DATE_FORMAT(MIN(rental_date),'%Y-%m') cohort
FROM rental
GROUP BY customer_id) SELECT cohort,COUNT(*) n
FROM c
GROUP BY cohort
ORDER BY cohort;

-- 2. Calculate next-month returning counts by cohort
-- A final zero may mean insufficient observation time.
WITH a AS (SELECT DISTINCT customer_id,DATE_FORMAT(rental_date,'%Y-%m-01') m
FROM rental),c AS (SELECT customer_id,MIN(m) m
FROM a
GROUP BY customer_id) SELECT c.m,COUNT(*) size_n,COUNT(a.customer_id) retained
FROM c
LEFT JOIN a ON c.customer_id=a.customer_id AND a.m=DATE_ADD(c.m,INTERVAL 1 MONTH)
GROUP BY c.m
ORDER BY c.m;

-- 3. Calculate days between successive rentals for customer 3
-- Two rentals on one date give zero.
SELECT rental_id,DATEDIFF(rental_date,LAG(rental_date) OVER(ORDER BY rental_date,rental_id)) AS gap_days
FROM rental
WHERE customer_id=3
ORDER BY rental_date,rental_id;

-- 4. Rank customers by payment value including ties
-- Rank after aggregation.
WITH s AS (SELECT customer_id,SUM(amount) v
FROM payment
GROUP BY customer_id) SELECT customer_id,v,DENSE_RANK() OVER(ORDER BY v DESC) AS position_n
FROM s
ORDER BY v DESC,customer_id;
