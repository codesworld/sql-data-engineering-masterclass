-- Start a fresh MySQL connection for each file.
USE sakila;

-- 1. Identify first rental month
-- The first observed event may precede actual acquisition only if history is incomplete or misdated. Treat it as first observed.
SELECT customer_id,DATE_FORMAT(MIN(rental_date),'%Y-%m-01') AS cohort
FROM rental
GROUP BY customer_id
ORDER BY customer_id;

-- 2. Build monthly active customers
-- Repeated rentals contribute once per month.
SELECT DATE_FORMAT(rental_date,'%Y-%m') AS period,COUNT(DISTINCT customer_id) AS active
FROM rental
GROUP BY period
ORDER BY period;
