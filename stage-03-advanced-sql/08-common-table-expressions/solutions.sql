-- Start a fresh MySQL connection for each file.
USE Chinook;

-- 1. Return above-average customer spend
-- Compare customer totals with their own mean.
WITH s AS (SELECT CustomerId,SUM(Total) v
FROM Invoice
GROUP BY CustomerId) SELECT *
FROM s
WHERE v>(SELECT AVG(v)
FROM s)
ORDER BY CustomerId;

-- 2. Build a six-month calendar starting January 2010
-- Use month starts to avoid end-of-month drift.
WITH RECURSIVE months(d) AS (SELECT DATE('2010-01-01')
UNION ALL SELECT DATE_ADD(d,INTERVAL 1 MONTH)
FROM months
WHERE d<'2010-06-01') SELECT d
FROM months
ORDER BY d;

-- 3. Find the largest album by track count with a deterministic tie break
-- The tie rule returns a single winner.
WITH sizes AS (SELECT AlbumId,COUNT(*) n
FROM Track
WHERE AlbumId IS NOT NULL
GROUP BY AlbumId) SELECT *
FROM sizes
ORDER BY n DESC,AlbumId
LIMIT 1;

-- 4. Traverse employees from their root and show depth
-- Depth limits bound recursion. Audit cycles separately.
WITH RECURSIVE team AS (SELECT EmployeeId,0 depth
FROM Employee
WHERE ReportsTo IS NULL
UNION ALL SELECT e.EmployeeId,t.depth+1
FROM Employee e
JOIN team t ON e.ReportsTo=t.EmployeeId
WHERE t.depth<20) SELECT *
FROM team
ORDER BY depth,EmployeeId;
