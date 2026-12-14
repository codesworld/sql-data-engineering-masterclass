# 08 Common Table Expressions

**How can several query steps stay readable?**

WITH names a statement-local result. A later CTE can consume an earlier one. A recursive CTE combines a seed with a repeated step and a stop condition. A view persists a definition, while a temporary table stores session data.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [Chinook](../../datasets/chinook/README.md). Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Calculate mean lifetime customer spend

```sql
WITH spend AS (SELECT CustomerId,SUM(Total) v
FROM Invoice
GROUP BY CustomerId) SELECT AVG(v)
FROM spend;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
39.467797
```

Each customer with invoices contributes once.

## 2. Generate integers one through five

```sql
WITH RECURSIVE seq(n) AS (SELECT 1
UNION ALL SELECT n+1
FROM seq
WHERE n<5) SELECT n
FROM seq
ORDER BY n;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1
2
3
4
```

The seed supplies 1 and the predicate stops after 5.

## Common pitfall

**Is a CTE always faster?** The optimiser may merge or materialise a CTE. Compare plans and row counts before drawing a conclusion.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Depth limits bound recursion. Audit cycles separately.
