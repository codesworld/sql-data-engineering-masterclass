-- Start a fresh MySQL connection for each file.
USE sakila;

-- 1. Number rentals within each customer
-- Partitioning retains rental detail.
SELECT customer_id,rental_id,ROW_NUMBER() OVER(PARTITION BY customer_id
ORDER BY rental_date,rental_id) AS pos
FROM rental
ORDER BY customer_id,pos
LIMIT 10;

-- 2. Compare film price ranks
-- Inspect the first change of price.
SELECT film_id,rental_rate,RANK() OVER(ORDER BY rental_rate DESC) AS r,DENSE_RANK() OVER(ORDER BY rental_rate DESC) AS dr
FROM film
ORDER BY r,film_id;
