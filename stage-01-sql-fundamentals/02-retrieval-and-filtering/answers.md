# Exercise answers and explanations

Attempt [exercises.md](exercises.md) first. This separate answer key matches its numbering. Use [solutions.sql](solutions.sql) for the runnable batch. Queries target MySQL 8.x; checked on MySQL 8.0.40. No live result counts are claimed here.

## 01. Customer contact list

```sql
SELECT CustomerId, FirstName, LastName, Email
FROM Customer
ORDER BY CustomerId;
```

**Why this works:** Projection selects only the requested columns.

## 02. German customers

```sql
SELECT CustomerId, FirstName, LastName
FROM Customer
WHERE Country = 'Germany'
ORDER BY CustomerId;
```

**Why this works:** Use WHERE for row filtering; text literals use quotes.

## 03. Premium-priced tracks

```sql
SELECT TrackId, Name, UnitPrice
FROM Track
WHERE UnitPrice > 0.99
ORDER BY UnitPrice DESC, TrackId;
```

**Why this works:** The unique tie-breaker makes ordering deterministic.

## 04. Longest tracks

```sql
SELECT TrackId, Name, Milliseconds
FROM Track
ORDER BY Milliseconds DESC, TrackId
LIMIT 10;
```

**Why this works:** LIMIT is meaningful for top-N only with an explicit ordering.

## 05. Missing company details

```sql
SELECT CustomerId, FirstName, LastName
FROM Customer
WHERE Company IS NULL
ORDER BY CustomerId;
```

**Why this works:** IS NULL tests missing information; = NULL does not.

## 06. Market coverage

```sql
SELECT DISTINCT Country
FROM Customer
ORDER BY Country;
```

**Why this works:** DISTINCT operates on the full selected tuple.

## 07. Regional contact campaign

```sql
SELECT CustomerId, Email, Country
FROM Customer
WHERE Country IN ('USA','Canada')
ORDER BY Country, CustomerId;
```

**Why this works:** IN is a readable alternative to equality conditions connected with OR.

## 08. Title search

```sql
SELECT TrackId, Name
FROM Track
WHERE Name LIKE '%love%'
ORDER BY TrackId;
```

**Why this works:** Case sensitivity depends on collation; leading wildcards may limit index use.

## 09. Invoice range

```sql
SELECT InvoiceId, Total
FROM Invoice
WHERE Total BETWEEN 10 AND 15
ORDER BY Total, InvoiceId;
```

**Why this works:** BETWEEN includes both bounds.

## 10. Customer page two

```sql
SELECT CustomerId, Email
FROM Customer
ORDER BY CustomerId
LIMIT 10 OFFSET 10;
```

**Why this works:** OFFSET skips ten rows. Stable ordering still does not freeze concurrent changes.

## 11. A calendar-year extract

```sql
SELECT InvoiceId, InvoiceDate, Total
FROM Invoice
WHERE InvoiceDate >= '2010-01-01' AND InvoiceDate < '2011-01-01'
ORDER BY InvoiceDate, InvoiceId;
```

**Why this works:** A half-open interval includes all times in the year without guessing the final time of day.

## 12. NULL-aware exclusion

```sql
SELECT CustomerId, Company
FROM Customer
WHERE Company <> 'JetBrains s.r.o.' OR Company IS NULL
ORDER BY CustomerId;
```

**Why this works:** A plain <> predicate drops NULL rows because the comparison is UNKNOWN.

## 13. Interview: operator precedence

```sql
SELECT CustomerId, Country, Company
FROM Customer
WHERE (Country = 'USA' OR Country = 'Canada') AND Company IS NOT NULL
ORDER BY CustomerId;
```

**Why this works:** Parentheses make the intended grouping explicit. AND binds more tightly than OR.

## 14. Interview: keyset pagination

```sql
SELECT TrackId, Name
FROM Track
WHERE TrackId > 100
ORDER BY TrackId
LIMIT 10;
```

**Why this works:** This uses the last-seen unique key instead of a growing offset.

## 15. Interview: distinct combinations

```sql
SELECT DISTINCT Country, City
FROM Customer
ORDER BY Country, City;
```

**Why this works:** A country with several cities contributes several distinct pairs.
