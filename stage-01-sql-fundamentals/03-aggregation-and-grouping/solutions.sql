-- Module 03 solutions. MySQL 8.0/8.4; read-only. MySQL Checked on MySQL 8.0.40.
USE Chinook;

-- 01. Invoice count
-- COUNT(*) measures rows, regardless of nullability.
SELECT COUNT(*) AS invoice_count FROM Invoice;

-- 02. Revenue summary
-- These metrics summarise the whole Invoice table into one row.
SELECT SUM(Total) AS revenue, ROUND(AVG(Total), 2) AS average_invoice, MIN(Total) AS smallest_invoice, MAX(Total) AS largest_invoice FROM Invoice;

-- 03. Present and missing company values
-- An empty string is present for this definition; COUNT ignores only NULL.
SELECT COUNT(*) AS customers, COUNT(Company) AS company_present, COUNT(*) - COUNT(Company) AS company_missing FROM Customer;

-- 04. Country coverage
-- COUNT(DISTINCT) counts unique present values, not customer rows.
SELECT COUNT(DISTINCT Country) AS country_count FROM Customer;

-- 05. Customers by country
-- Output grain: one country.
SELECT Country, COUNT(*) AS customer_count FROM Customer GROUP BY Country ORDER BY customer_count DESC, Country;

-- 06. Country and city groups
-- Output grain changes to one country/city pair.
SELECT Country, City, COUNT(*) AS customer_count FROM Customer GROUP BY Country, City ORDER BY Country, City;

-- 07. Revenue by billing country
-- BillingCountry describes the invoice, not necessarily the current customer location.
SELECT BillingCountry, COUNT(*) AS invoice_count, SUM(Total) AS revenue, ROUND(AVG(Total), 2) AS average_invoice FROM Invoice GROUP BY BillingCountry ORDER BY revenue DESC, BillingCountry;

-- 08. Active customer markets
-- HAVING filters groups after counting; WHERE COUNT(*) is not valid here.
SELECT Country, COUNT(*) AS customer_count FROM Customer GROUP BY Country HAVING COUNT(*) >= 5 ORDER BY customer_count DESC, Country;

-- 09. Year-specific market revenue
-- WHERE filters dated rows first; HAVING filters the resulting revenue groups.
SELECT BillingCountry, COUNT(*) AS invoice_count, SUM(Total) AS revenue FROM Invoice WHERE InvoiceDate >= '2010-01-01' AND InvoiceDate < '2011-01-01' GROUP BY BillingCountry HAVING SUM(Total) >= 50 ORDER BY revenue DESC, BillingCountry;

-- 10. Frequent buyers by ID
-- One table suffices; customer names would require a later JOIN lesson.
SELECT CustomerId, COUNT(*) AS invoice_count, SUM(Total) AS revenue FROM Invoice GROUP BY CustomerId HAVING COUNT(*) >= 5 ORDER BY revenue DESC, CustomerId;

-- 11. Conditional invoice counts
-- Total is NOT NULL in Chinook, so these two disjoint buckets sum to invoice_count.
SELECT BillingCountry, COUNT(*) AS invoice_count, SUM(CASE WHEN Total >= 10 THEN 1 ELSE 0 END) AS invoices_at_least_10, SUM(CASE WHEN Total < 10 THEN 1 ELSE 0 END) AS invoices_below_10 FROM Invoice GROUP BY BillingCountry ORDER BY BillingCountry;

-- 12. Company completeness
-- This measures non-NULL completeness, not company validity or blank-string completeness.
SELECT Country, COUNT(*) AS customer_count, ROUND(100.0 * COUNT(Company) / NULLIF(COUNT(*), 0), 2) AS company_completeness_pct FROM Customer GROUP BY Country ORDER BY company_completeness_pct, Country;

-- 13. Empty input investigation
-- The first query returns one row (0, NULL, NULL, 0); the second returns no rows.
SELECT COUNT(*) AS invoice_count, SUM(Total) AS revenue, AVG(Total) AS average_invoice, COALESCE(SUM(Total), 0) AS revenue_or_zero FROM Invoice WHERE 1 = 0;
SELECT BillingCountry, COUNT(*) AS invoice_count FROM Invoice WHERE 1 = 0 GROUP BY BillingCountry ORDER BY BillingCountry;

-- 14. Units versus lines
-- COUNT counts lines; SUM(Quantity) counts units. Equal sample values do not make the definitions interchangeable.
SELECT COUNT(*) AS line_count, SUM(Quantity) AS units_sold, SUM(UnitPrice * Quantity) AS line_revenue FROM InvoiceLine;

-- 15. Weighted price — interview
-- AVG(UnitPrice) weights each line equally; this expression weights by sold quantity.
SELECT ROUND(SUM(UnitPrice * Quantity) / NULLIF(SUM(Quantity), 0), 4) AS weighted_unit_price FROM InvoiceLine;

-- 16. Repair a grouped query — interview
-- InvoiceId is not the country grain; remove it. Aggregate thresholds belong in HAVING at this query level.
SELECT BillingCountry, SUM(Total) AS revenue FROM Invoice GROUP BY BillingCountry HAVING SUM(Total) > 100 ORDER BY revenue DESC, BillingCountry;
