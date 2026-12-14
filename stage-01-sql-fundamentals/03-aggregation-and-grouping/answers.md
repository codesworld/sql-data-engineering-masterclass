# Exercise answers and explanations

Attempt [exercises.md](exercises.md) first. This separate answer key matches its numbering. Use [solutions.sql](solutions.sql) for the runnable batch. Queries target MySQL 8.x; checked on MySQL 8.0.40. No live result counts are claimed here.

## 01. Invoice count

```sql
SELECT COUNT(*) AS invoice_count
FROM Invoice;
```

**Why this works:** COUNT(*) measures rows, regardless of nullability.

## 02. Revenue summary

```sql
SELECT SUM(Total) AS revenue, ROUND(AVG(Total), 2) AS average_invoice, MIN(Total) AS smallest_invoice, MAX(Total) AS largest_invoice
FROM Invoice;
```

**Why this works:** These metrics summarise the whole Invoice table into one row.

## 03. Present and missing company values

```sql
SELECT COUNT(*) AS customers, COUNT(Company) AS company_present, COUNT(*) - COUNT(Company) AS company_missing
FROM Customer;
```

**Why this works:** An empty string is present for this definition; COUNT ignores only NULL.

## 04. Country coverage

```sql
SELECT COUNT(DISTINCT Country) AS country_count
FROM Customer;
```

**Why this works:** COUNT(DISTINCT) counts unique present values, not customer rows.

## 05. Customers by country

```sql
SELECT Country, COUNT(*) AS customer_count
FROM Customer
GROUP BY Country
ORDER BY customer_count DESC, Country;
```

**Why this works:** Output grain: one country.

## 06. Country and city groups

```sql
SELECT Country, City, COUNT(*) AS customer_count
FROM Customer
GROUP BY Country, City
ORDER BY Country, City;
```

**Why this works:** Output grain changes to one country/city pair.

## 07. Revenue by billing country

```sql
SELECT BillingCountry, COUNT(*) AS invoice_count, SUM(Total) AS revenue, ROUND(AVG(Total), 2) AS average_invoice
FROM Invoice
GROUP BY BillingCountry
ORDER BY revenue DESC, BillingCountry;
```

**Why this works:** BillingCountry describes the invoice, not necessarily the current customer location.

## 08. Active customer markets

```sql
SELECT Country, COUNT(*) AS customer_count
FROM Customer
GROUP BY Country
HAVING COUNT(*) >= 5
ORDER BY customer_count DESC, Country;
```

**Why this works:** HAVING filters groups after counting; WHERE COUNT(*) is not valid here.

## 09. Year-specific market revenue

```sql
SELECT BillingCountry, COUNT(*) AS invoice_count, SUM(Total) AS revenue
FROM Invoice
WHERE InvoiceDate >= '2010-01-01' AND InvoiceDate < '2011-01-01'
GROUP BY BillingCountry
HAVING SUM(Total) >= 50
ORDER BY revenue DESC, BillingCountry;
```

**Why this works:** WHERE filters dated rows first; HAVING filters the resulting revenue groups.

## 10. Frequent buyers by ID

```sql
SELECT CustomerId, COUNT(*) AS invoice_count, SUM(Total) AS revenue
FROM Invoice
GROUP BY CustomerId
HAVING COUNT(*) >= 5
ORDER BY revenue DESC, CustomerId;
```

**Why this works:** One table suffices; customer names would require a later JOIN lesson.

## 11. Conditional invoice counts

```sql
SELECT BillingCountry, COUNT(*) AS invoice_count, SUM(CASE WHEN Total >= 10 THEN 1 ELSE 0 END) AS invoices_at_least_10, SUM(CASE WHEN Total < 10 THEN 1 ELSE 0 END) AS invoices_below_10
FROM Invoice
GROUP BY BillingCountry
ORDER BY BillingCountry;
```

**Why this works:** Total is NOT NULL in Chinook, so these two disjoint buckets sum to invoice_count.

## 12. Company completeness

```sql
SELECT Country, COUNT(*) AS customer_count, ROUND(100.0 * COUNT(Company) / NULLIF(COUNT(*), 0), 2) AS company_completeness_pct
FROM Customer
GROUP BY Country
ORDER BY company_completeness_pct, Country;
```

**Why this works:** This measures non-NULL completeness, not company validity or blank-string completeness.

## 13. Empty input investigation

```sql
SELECT COUNT(*) AS invoice_count, SUM(Total) AS revenue, AVG(Total) AS average_invoice, COALESCE(SUM(Total), 0) AS revenue_or_zero
FROM Invoice
WHERE 1 = 0;
SELECT BillingCountry, COUNT(*) AS invoice_count
FROM Invoice
WHERE 1 = 0
GROUP BY BillingCountry
ORDER BY BillingCountry;
```

**Why this works:** The first query returns one row (0, NULL, NULL, 0); the second returns no rows.

## 14. Units versus lines

```sql
SELECT COUNT(*) AS line_count, SUM(Quantity) AS units_sold, SUM(UnitPrice * Quantity) AS line_revenue
FROM InvoiceLine;
```

**Why this works:** COUNT counts lines; SUM(Quantity) counts units. Equal sample values do not make the definitions interchangeable.

## 15. Weighted price — interview

```sql
SELECT ROUND(SUM(UnitPrice * Quantity) / NULLIF(SUM(Quantity), 0), 4) AS weighted_unit_price
FROM InvoiceLine;
```

**Why this works:** AVG(UnitPrice) weights each line equally; this expression weights by sold quantity.

## 16. Repair a grouped query — interview

```sql
SELECT BillingCountry, SUM(Total) AS revenue
FROM Invoice
GROUP BY BillingCountry
HAVING SUM(Total) > 100
ORDER BY revenue DESC, BillingCountry;
```

**Why this works:** InvoiceId is not the country grain; remove it. Aggregate thresholds belong in HAVING at this query level.
