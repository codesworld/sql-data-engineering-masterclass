-- Start a fresh MySQL connection for each file.
USE northwind;

-- 1. Normalise city labels and count each group
-- Case folding may collapse spelling variants.
SELECT LOWER(TRIM(city)) AS city_key,COUNT(*) AS n
FROM customers
GROUP BY LOWER(TRIM(city))
ORDER BY city_key;

-- 2. Find duplicate nonblank company keys
-- Review candidates before merging.
SELECT LOWER(TRIM(company)) AS k,COUNT(*) AS n
FROM customers
WHERE NULLIF(TRIM(company),'') IS NOT NULL
GROUP BY LOWER(TRIM(company))
HAVING COUNT(*)>1
ORDER BY k;

-- 3. Collapse repeated internal whitespace in a sample
-- TRIM alone leaves the middle spaces.
SELECT REGEXP_REPLACE(TRIM('  New    York  '),'[[:space:]]+',' ') AS city;

-- 4. Report blank or missing cities
-- A zero-row result is valid.
SELECT id,city
FROM customers
WHERE NULLIF(TRIM(city),'') IS NULL
ORDER BY id;
