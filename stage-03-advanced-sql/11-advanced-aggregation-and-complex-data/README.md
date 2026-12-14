# 11 Advanced Aggregation And Complex Data

**How do reports combine subtotals and flexible attributes?**

WITH ROLLUP adds hierarchical totals in grouping order. GROUPING marks synthetic NULLs. Conditional aggregation pivots known categories into columns. JSON_TABLE projects typed rows from arrays. For arbitrary grouping sets on MySQL combine labelled aggregates using UNION ALL.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [sakila](../../datasets/sakila/README.md). Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Report film counts including a grand total

```sql
SELECT rating,GROUPING(rating) AS is_total,COUNT(*) n
FROM film
GROUP BY rating WITH ROLLUP;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
G  |  0  |  178
PG  |  0  |  194
PG-13  |  0  |  223
R  |  0  |  195
```

The grand total has is_total equal to one.

## 2. Expand an array into integers

```sql
SELECT j.id
FROM JSON_TABLE('[3,7]','$[*]' COLUMNS(id INT PATH '$')) j
ORDER BY j.id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
3
7
```

The wildcard emits one row per element.

## Common pitfall

**Can NULL alone identify a subtotal?** A real category can also be NULL. GROUPING distinguishes the synthetic total.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Typed extraction permits numeric arithmetic.
