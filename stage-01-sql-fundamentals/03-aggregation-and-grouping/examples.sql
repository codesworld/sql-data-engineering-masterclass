-- Module 03: read-only MySQL 8.0/8.4 examples. Server Checked on MySQL 8.0.40.
USE Chinook;

-- 01. One summary row for the whole Invoice table.
SELECT COUNT(*) AS invoice_count, SUM(Total) AS revenue,
       ROUND(AVG(Total), 2) AS average_invoice, MIN(Total) AS smallest_invoice,
       MAX(Total) AS largest_invoice FROM Invoice;

-- 02. COUNT(column) counts only present values.
SELECT COUNT(*) AS customers, COUNT(Company) AS company_present,
       COUNT(*) - COUNT(Company) AS company_missing FROM Customer;

-- 03. Unique countries, not customer rows.
SELECT COUNT(DISTINCT Country) AS country_count FROM Customer;

-- 04. One row per country; an explicit tie-breaker stabilises output order.
SELECT Country, COUNT(*) AS customer_count FROM Customer
GROUP BY Country ORDER BY customer_count DESC, Country;

-- 05. Adding City changes the output grain.
SELECT Country, City, COUNT(*) AS customer_count FROM Customer
GROUP BY Country, City ORDER BY Country, City;

-- 06. WHERE limits input rows; HAVING limits the resulting groups.
SELECT BillingCountry, COUNT(*) AS invoice_count, SUM(Total) AS revenue
FROM Invoice
WHERE InvoiceDate >= '2010-01-01' AND InvoiceDate < '2011-01-01'
GROUP BY BillingCountry HAVING SUM(Total) >= 50
ORDER BY revenue DESC, BillingCountry;

-- 07. CASE maps each row to a number before SUM aggregates it.
SELECT Country, COUNT(*) AS customers,
       SUM(CASE WHEN Company IS NULL THEN 1 ELSE 0 END) AS company_missing,
       ROUND(100.0 * COUNT(Company) / NULLIF(COUNT(*), 0), 2) AS completeness_pct
FROM Customer GROUP BY Country ORDER BY Country;

-- 08. Zero matching rows: one ungrouped summary, but no grouped result rows.
SELECT COUNT(*) AS invoices, SUM(Total) AS revenue,
       AVG(Total) AS average_invoice, COALESCE(SUM(Total), 0) AS revenue_or_zero
FROM Invoice WHERE 1 = 0;
SELECT BillingCountry, COUNT(*) AS invoices FROM Invoice WHERE 1 = 0
GROUP BY BillingCountry ORDER BY BillingCountry;

-- 09. Different business measures: lines, units and sold line value.
SELECT COUNT(*) AS line_count, SUM(Quantity) AS units_sold,
       SUM(UnitPrice * Quantity) AS line_revenue FROM InvoiceLine;

-- 10. Quantity-weighted price; do not silently assume every line has one unit.
SELECT ROUND(SUM(UnitPrice * Quantity) / NULLIF(SUM(Quantity), 0), 4)
       AS weighted_unit_price FROM InvoiceLine;
