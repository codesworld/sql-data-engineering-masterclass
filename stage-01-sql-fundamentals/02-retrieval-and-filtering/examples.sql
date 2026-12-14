-- MySQL 8.0/8.4. Read-only worked examples; Checked on MySQL 8.0.40.
USE Chinook;
-- 1. Project just the columns required by a contact export.
SELECT CustomerId, FirstName AS given_name, Email FROM Customer ORDER BY CustomerId LIMIT 5;
-- 2. Combine a country filter with a missing-value condition.
SELECT CustomerId, Country, Company FROM Customer
WHERE Country IN ('France','Germany') AND Company IS NOT NULL ORDER BY CustomerId;
-- 3. Use a unique key to break equal-price ties.
SELECT TrackId, Name, UnitPrice FROM Track
WHERE UnitPrice >= 1.99 ORDER BY UnitPrice DESC, TrackId LIMIT 5;
-- 4. Find missing fax numbers; '= NULL' would not work.
SELECT CustomerId, Fax FROM Customer WHERE Fax IS NULL ORDER BY CustomerId;
-- 5. A prefix pattern; collation controls case sensitivity.
SELECT TrackId, Name FROM Track WHERE Name LIKE 'Rock%' ORDER BY TrackId;
-- 6. A half-open month boundary includes every time on the final day.
SELECT InvoiceId, InvoiceDate FROM Invoice
WHERE InvoiceDate >= '2010-02-01' AND InvoiceDate < '2010-03-01'
ORDER BY InvoiceDate, InvoiceId;
