# 03 — Aggregation and Grouping

Status: authored; learner practice is pending. Prerequisite: [Module 02](../02-retrieval-and-filtering/README.md). No JOIN, subquery, CTE or window-function knowledge is required. Allow two sessions of 45–60 minutes.

## 1. What changes when we aggregate?

A normal SELECT returns individual records. Aggregation answers questions about a collection: how many records, how much money, what average? First decide the **output grain**: what does one result row represent?

| Question | Source | One output row represents |
|---|---|---|
| How many invoices exist? | Invoice | The whole selected dataset |
| What is the revenue per billing country? | Invoice | One billing country |
| How many customers live in each country/city? | Customer | One country/city pair |

Without GROUP BY, aggregate functions summarise all selected rows together. With GROUP BY, they summarise each group separately. GROUP BY does not guarantee result order; use ORDER BY.

![Original aggregation flow](assets/aggregation-flow.svg)

## 2. See the calculation before writing SQL

This is a tiny illustrative dataset, **not a claimed Chinook query result**:

| InvoiceId | BillingCountry | Total |
|---|---|---|
| 1 | UK | 10.00 |
| 2 | UK | 20.00 |
| 3 | USA | 5.00 |
| 4 | USA | 15.00 |

```sql
SELECT BillingCountry, COUNT(*) AS invoice_count,
       SUM(Total) AS revenue, AVG(Total) AS average_invoice
FROM Invoice
GROUP BY BillingCountry
ORDER BY BillingCountry;
```

For the illustrative rows, the output is:

| BillingCountry | invoice_count | revenue | average_invoice |
|---|---|---|---|
| UK | 2 | 30.00 | 15.00 |
| USA | 2 | 20.00 | 10.00 |

Read it aloud: take invoices, put matching countries into groups, and calculate one set of metrics for each group. The runnable query uses the real Chinook Invoice table, so its output will differ from this teaching example.

## 3. The five core aggregate functions

| Function | Meaning | NULL behaviour |
|---|---|---|
| COUNT(*) | Number of rows | Includes rows containing NULLs |
| COUNT(column) | Number of non-NULL values | Ignores NULL |
| SUM(column) | Total of present numeric values | Ignores NULL |
| AVG(column) | Sum divided by number of present values | Ignores NULL; does not divide by all rows |
| MIN / MAX | Smallest / largest present value | Ignores NULL |

```sql
SELECT COUNT(*) AS invoice_count,
       SUM(Total) AS revenue,
       ROUND(AVG(Total), 2) AS average_invoice,
       MIN(Total) AS smallest_invoice,
       MAX(Total) AS largest_invoice
FROM Invoice;
```

`ROUND(value, 2)` rounds to two decimal places. Prefer rounding the final result rather than each input when the business rule calls for an aggregate total. COUNT(DISTINCT Country) counts distinct **non-NULL** countries; COUNT(Country) counts customer rows with a present country.

## 4. GROUP BY one column, then two

```sql
SELECT Country, COUNT(*) AS customer_count
FROM Customer
GROUP BY Country
ORDER BY customer_count DESC, Country;
```

Now change the grain to country/city pairs:

```sql
SELECT Country, City, COUNT(*) AS customer_count
FROM Customer
GROUP BY Country, City
ORDER BY Country, City;
```

Adding City changes the groups, not just the display. A NULL grouping key forms a NULL group. Text grouping follows collation rules, so differently cased strings may belong to the same group.

For this module, explicitly group every selected non-aggregate column. MySQL's ONLY_FULL_GROUP_BY also recognises some functional dependencies, but arbitrary ungrouped columns are not a reliable shortcut. Do not disable that mode to hide an unclear query.

## 5. WHERE versus HAVING, step by step

**An aggregate does not automatically require HAVING.** `SELECT SUM(Total) FROM Invoice;` is complete by itself. HAVING is needed when you want to filter the aggregate groups, such as retaining only countries above a revenue threshold. GROUP BY without HAVING is also valid.

**Question:** Among invoices dated in 2010, which billing countries generated at least 50 in revenue?

```sql
SELECT BillingCountry, COUNT(*) AS invoice_count, SUM(Total) AS revenue
FROM Invoice
WHERE InvoiceDate >= '2010-01-01' AND InvoiceDate < '2011-01-01'
GROUP BY BillingCountry
HAVING SUM(Total) >= 50
ORDER BY revenue DESC, BillingCountry;
```

1. FROM chooses invoice records.
2. WHERE retains individual invoices in the requested period.
3. GROUP BY forms country groups from those retained invoices.
4. HAVING retains groups meeting the aggregate threshold.
5. SELECT produces the metrics; ORDER BY arranges the output.

This is a logical explanation, not the optimiser's physical plan. `WHERE SUM(Total) >= 50` is wrong at this query level because the groups have not been formed there. `WHERE Total >= 50` is valid SQL but answers a different question: it discards individual small invoices before summing.

MySQL permits a SELECT alias in HAVING; using the aggregate expression directly makes the intent clearer across dialects. A HAVING clause is not a replacement for normal row filters.

## 6. NULL, zero and an empty dataset

For values **10, NULL, 20, 0**:

| Expression | Result | Why |
|---|---|---|
| COUNT(*) | 4 | Four rows |
| COUNT(amount) | 3 | Three present values |
| SUM(amount) | 30 | NULL ignored, zero included |
| AVG(amount) | 10 | 30 / 3 |
| AVG(COALESCE(amount, 0)) | 7.5 | Missing value replaced with zero: 30 / 4 |

`COALESCE(x, 0)` chooses x when it is non-NULL, otherwise zero. Replacing unknown values with zero changes the business assumption; do not do it automatically.

An ungrouped aggregate over zero matching rows still returns one summary row: COUNT is 0, while SUM/AVG/MIN/MAX are NULL. Use COALESCE(SUM(...), 0) only when zero is the intended reporting value. A grouped query over no input rows returns **no groups**, so COALESCE cannot manufacture missing groups. An all-NULL group similarly has COUNT(*) > 0 but COUNT(column) = 0.

## 7. Conditional aggregation and percentages

Introduce CASE as a per-row expression: `CASE WHEN condition THEN value ELSE other_value END`. It does not filter out rows; it supplies a value that can be aggregated.

```sql
SELECT Country, COUNT(*) AS customer_count,
       SUM(CASE WHEN Company IS NULL THEN 1 ELSE 0 END) AS missing_company,
       ROUND(100.0 * COUNT(Company) / NULLIF(COUNT(*), 0), 2)
           AS company_completeness_pct
FROM Customer
GROUP BY Country
ORDER BY Country;
```

`NULLIF(x, 0)` returns NULL when x is zero, preventing a zero denominator. Completeness here means **non-NULL**, not valid, non-blank or accurate. State that definition in reports. An empty input's percentage is undefined, not automatically 0%.

Pitfall: `COUNT(CASE WHEN condition THEN 1 ELSE 0 END)` counts both 1 and 0 because both are non-NULL. Use SUM with ELSE 0, or COUNT with no ELSE (non-matches become NULL).

## 8. Business metrics: choose the right measure

Invoice.Total is invoice-level revenue. Track.UnitPrice is a catalogue price, so SUM(Track.UnitPrice) is not sales revenue. InvoiceLine has line quantities and unit prices: `SUM(UnitPrice * Quantity)` represents sold line value. `SUM(Quantity)` counts units; COUNT(*) counts lines. They need not be equal even if a particular sample makes them look equal.

A weighted unit price is `SUM(UnitPrice * Quantity) / NULLIF(SUM(Quantity), 0)`, not necessarily AVG(UnitPrice). Never use SUM(DISTINCT Total) to repair duplicate invoices: distinct invoices can have equal totals. JOIN-related double counting is covered after JOINs.

## 9. Practice route

1. Read sections 1–5; run examples 1–6 and attempt exercises 1–8.
2. Read sections 6–8; run examples 7–10 and attempt exercises 9–16.
3. Before each query, write: source table, output grain, row filters, metrics, group filters and ordering.
4. Compare [solutions.sql](solutions.sql), then explain [interview questions](interview-questions.md) without reading their answers.

Use [examples.sql](examples.sql) and [exercises.md](exercises.md). All SQL is read-only. Do not re-run the destructive Chinook import just to start this lesson. Record learner results in [PROGRESS.md](../../PROGRESS.md); authored material does not count as completed practice.

## Separate answer key

After attempting the exercises, read [answers.md](answers.md) for each SQL answer and explanation. [solutions.sql](solutions.sql) contains the same answers as a runnable SQL batch.
