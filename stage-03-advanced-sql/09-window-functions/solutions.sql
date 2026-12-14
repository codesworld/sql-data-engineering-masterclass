-- Start a fresh MySQL connection for each file.
USE sakila;

-- 1. Return the latest rental per customer
-- Filter in the outer query after numbering.
WITH x AS (SELECT customer_id,rental_id,ROW_NUMBER() OVER(PARTITION BY customer_id
ORDER BY rental_date DESC,rental_id DESC) n
FROM rental) SELECT customer_id,rental_id
FROM x
WHERE n=1
ORDER BY customer_id;

-- 2. Show cumulative payments for customer 1
-- An explicit frame advances one payment at a time.
SELECT payment_id,SUM(amount) OVER(ORDER BY payment_date,payment_id ROWS UNBOUNDED PRECEDING) AS running
FROM payment
WHERE customer_id=1
ORDER BY payment_date,payment_id;

-- 3. Show each previous rental date for customer 1
-- The first row has no predecessor.
SELECT rental_id,rental_date,LAG(rental_date) OVER(ORDER BY rental_date,rental_id) AS prior_date
FROM rental
WHERE customer_id=1
ORDER BY rental_date,rental_id;

-- 4. Calculate a three-payment moving mean for customer 2
-- The first frames contain fewer than three rows.
SELECT payment_id,AVG(amount) OVER(ORDER BY payment_date,payment_id ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving
FROM payment
WHERE customer_id=2
ORDER BY payment_date,payment_id;
