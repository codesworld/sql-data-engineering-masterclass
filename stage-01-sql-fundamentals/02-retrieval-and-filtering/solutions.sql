-- MySQL 8.0/8.4. Read-only solutions. Checked on MySQL 8.0.40.
USE Chinook;

-- 1. Customer contact list
-- Projection selects only the requested columns.
SELECT CustomerId, FirstName, LastName, Email FROM Customer ORDER BY CustomerId;

-- 2. German customers
-- Use WHERE for row filtering; text literals use quotes.
SELECT CustomerId, FirstName, LastName FROM Customer WHERE Country = 'Germany' ORDER BY CustomerId;

-- 3. Premium-priced tracks
-- The unique tie-breaker makes ordering deterministic.
SELECT TrackId, Name, UnitPrice FROM Track WHERE UnitPrice > 0.99 ORDER BY UnitPrice DESC, TrackId;

-- 4. Longest tracks
-- LIMIT is meaningful for top-N only with an explicit ordering.
SELECT TrackId, Name, Milliseconds FROM Track ORDER BY Milliseconds DESC, TrackId LIMIT 10;

-- 5. Missing company details
-- IS NULL tests missing information; = NULL does not.
SELECT CustomerId, FirstName, LastName FROM Customer WHERE Company IS NULL ORDER BY CustomerId;

-- 6. Market coverage
-- DISTINCT operates on the full selected tuple.
SELECT DISTINCT Country FROM Customer ORDER BY Country;

-- 7. Regional contact campaign
-- IN is a readable alternative to equality conditions connected with OR.
SELECT CustomerId, Email, Country FROM Customer WHERE Country IN ('USA','Canada') ORDER BY Country, CustomerId;

-- 8. Title search
-- Case sensitivity depends on collation; leading wildcards may limit index use.
SELECT TrackId, Name FROM Track WHERE Name LIKE '%love%' ORDER BY TrackId;

-- 9. Invoice range
-- BETWEEN includes both bounds.
SELECT InvoiceId, Total FROM Invoice WHERE Total BETWEEN 10 AND 15 ORDER BY Total, InvoiceId;

-- 10. Customer page two
-- OFFSET skips ten rows. Stable ordering still does not freeze concurrent changes.
SELECT CustomerId, Email FROM Customer ORDER BY CustomerId LIMIT 10 OFFSET 10;

-- 11. A calendar-year extract
-- A half-open interval includes all times in the year without guessing the final time of day.
SELECT InvoiceId, InvoiceDate, Total FROM Invoice WHERE InvoiceDate >= '2010-01-01' AND InvoiceDate < '2011-01-01' ORDER BY InvoiceDate, InvoiceId;

-- 12. NULL-aware exclusion
-- A plain <> predicate drops NULL rows because the comparison is UNKNOWN.
SELECT CustomerId, Company FROM Customer WHERE Company <> 'JetBrains s.r.o.' OR Company IS NULL ORDER BY CustomerId;

-- 13. Interview: operator precedence
-- Parentheses make the intended grouping explicit. AND binds more tightly than OR.
SELECT CustomerId, Country, Company FROM Customer WHERE (Country = 'USA' OR Country = 'Canada') AND Company IS NOT NULL ORDER BY CustomerId;

-- 14. Interview: keyset pagination
-- This uses the last-seen unique key instead of a growing offset.
SELECT TrackId, Name FROM Track WHERE TrackId > 100 ORDER BY TrackId LIMIT 10;

-- 15. Interview: distinct combinations
-- A country with several cities contributes several distinct pairs.
SELECT DISTINCT Country, City FROM Customer ORDER BY Country, City;
