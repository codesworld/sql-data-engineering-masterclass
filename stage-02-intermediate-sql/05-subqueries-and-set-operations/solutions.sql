-- Start a fresh MySQL connection for each file.
USE Chinook;

-- 1. Find artists without albums using a subquery
-- Compare the result with the anti join in 04.
SELECT ArtistId
FROM Artist r
WHERE NOT EXISTS(SELECT 1
FROM Album a
WHERE a.ArtistId=r.ArtistId)
ORDER BY ArtistId;

-- 2. Combine customer and employee countries without duplicates
-- Both branches must supply compatible columns.
SELECT Country
FROM Customer UNION SELECT Country
FROM Employee
ORDER BY Country;

-- 3. Find countries in both populations
-- INTERSECT defaults to distinct results.
SELECT Country
FROM Customer
INTERSECT SELECT Country
FROM Employee
ORDER BY Country;

-- 4. Find customer countries absent from employees
-- Reversing the branches changes the question.
SELECT Country
FROM Customer
EXCEPT SELECT Country
FROM Employee
ORDER BY Country;
