# Aggregation exercises — no JOINs required

Prerequisites: Module 02 and this lesson. Use Chinook. All exercises are read-only. Try each query before consulting solutions.sql. Explain the output grain and NULL behaviour.

## Basic aggregates

### 01. Invoice count

Count all invoices. Return invoice_count.

### 02. Revenue summary

Return total revenue, mean invoice total rounded to two decimals, smallest invoice and largest invoice.

### 03. Present and missing company values

Return total customers, customers with a non-NULL Company and customers with NULL Company.

### 04. Country coverage

Count distinct non-NULL customer countries. Return country_count.

## Grouping and business reports

### 05. Customers by country

Count customers in each country. Sort by count descending and country ascending.

### 06. Country and city groups

Count customers for each Country/City pair. Sort by Country, then City.

### 07. Revenue by billing country

For each BillingCountry, report invoice count, revenue and average invoice total rounded to two decimals. Sort by revenue descending, then country.

### 08. Active customer markets

Return countries with at least five customers, with their counts. Sort by count descending and Country.

## Row filters, group filters and quality metrics

### 09. Year-specific market revenue

For invoices in 2010 only, return billing countries with total revenue at least 50. Include invoice count and revenue; sort by revenue descending then country.

### 10. Frequent buyers by ID

Find CustomerIds with at least five invoices. Show invoice count and revenue, ordered by revenue descending then CustomerId. Names are deliberately not requested.

### 11. Conditional invoice counts

By BillingCountry, count invoices with Total >= 10 and invoices below 10. Also show total invoice count. Sort by country.

### 12. Company completeness

For each country, show customer count and the percentage of non-NULL Company values, rounded to two decimals. Order by percentage ascending and Country.

## Edge cases and interview practice

### 13. Empty input investigation

Use WHERE 1 = 0 on Invoice. Return COUNT(*), SUM(Total), AVG(Total) and a zero-defaulted sum. Then run a grouped version by BillingCountry and explain the different result shape.

### 14. Units versus lines

From InvoiceLine, return line count, units sold and total line revenue. Do not confuse catalogue price with sold value.

### 15. Weighted price — interview

Calculate the average price per sold unit from InvoiceLine, rounded to four decimals, with a zero-denominator guard. Explain why AVG(UnitPrice) can differ.

### 16. Repair a grouped query — interview

A colleague writes SELECT BillingCountry, InvoiceId, SUM(Total) FROM Invoice WHERE SUM(Total) > 100 GROUP BY BillingCountry. Repair it to report one row per country with revenue above 100. Explain both errors and sort by revenue descending then country.

## Self-check

Can you explain why WHERE Total >= 50 and HAVING SUM(Total) >= 50 answer different questions? Why does COUNT(Company) differ from COUNT(*)? What happens when no rows match? Record your actual results, not just whether the editor accepted the query.

## Answers — open after your attempt

The separate [answer key](answers.md) contains SQL and explanations. The executable version is [solutions.sql](solutions.sql).
