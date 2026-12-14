-- Start a fresh MySQL connection for each file.
USE Chinook;

-- 1. Find tracks priced above the catalogue average
-- The uncorrelated average has one row.
SELECT TrackId,UnitPrice
FROM Track
WHERE UnitPrice>(SELECT AVG(UnitPrice)
FROM Track)
ORDER BY TrackId;

-- 2. Find customers with a purchase over 15
-- The inner query uses the current customer ID.
SELECT c.CustomerId
FROM Customer c
WHERE EXISTS(SELECT 1
FROM Invoice i
WHERE i.CustomerId=c.CustomerId AND i.Total>15)
ORDER BY c.CustomerId;
