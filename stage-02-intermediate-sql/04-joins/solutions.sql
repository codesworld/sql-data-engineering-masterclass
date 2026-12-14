-- Start a fresh MySQL connection for each file.
USE Chinook;

-- 1. List employees with manager surnames, including the root
-- The manager alias is nullable.
SELECT e.EmployeeId,e.LastName,m.LastName AS manager
FROM Employee e
LEFT JOIN Employee m ON m.EmployeeId=e.ReportsTo
ORDER BY e.EmployeeId;

-- 2. Find artists without albums
-- Test a non-nullable child key.
SELECT r.ArtistId,r.Name
FROM Artist r
LEFT JOIN Album a ON a.ArtistId=r.ArtistId
WHERE a.AlbumId IS NULL
ORDER BY r.ArtistId;

-- 3. Count orders per Northwind customer including zero
-- The MyWind variant uses lower-case plural names.
SELECT c.id,COUNT(o.id) AS orders_placed
FROM northwind.customers c
LEFT JOIN northwind.orders o ON o.customer_id=c.id
GROUP BY c.id
ORDER BY c.id;

-- 4. Calculate sold value per customer from lines
-- Only line values are additive at this grain.
SELECT i.CustomerId,SUM(l.Quantity*l.UnitPrice) AS sold
FROM Invoice i
JOIN InvoiceLine l ON l.InvoiceId=i.InvoiceId
GROUP BY i.CustomerId
ORDER BY sold DESC,i.CustomerId;
