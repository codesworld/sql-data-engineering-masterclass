# 05 Subqueries And Set Operations

**Which customers qualify without duplicating their records?**

A scalar subquery supplies one value. A correlated subquery refers to its outer row. EXISTS checks for at least one matching row and avoids multiplying the outer rows. UNION removes duplicate output tuples while UNION ALL preserves them. INTERSECT keeps shared tuples and EXCEPT returns left-only tuples in MySQL 8.0.31 and later.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [Chinook](../../datasets/chinook/README.md). Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Find tracks priced above the catalogue average

```sql
SELECT TrackId,UnitPrice
FROM Track
WHERE UnitPrice>(SELECT AVG(UnitPrice)
FROM Track)
ORDER BY TrackId;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
2819  |  1.99
2820  |  1.99
2821  |  1.99
2822  |  1.99
```

The uncorrelated average has one row.

## 2. Find customers with a purchase over 15

```sql
SELECT c.CustomerId
FROM Customer c
WHERE EXISTS(SELECT 1
FROM Invoice i
WHERE i.CustomerId=c.CustomerId AND i.Total>15)
ORDER BY c.CustomerId;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
4
5
6
7
```

The inner query uses the current customer ID.

## Common pitfall

**Why can NOT IN miss every unmatched key?** A NULL in the inner list can make comparisons UNKNOWN. NOT EXISTS expresses the absence of an equal key directly.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Reversing the branches changes the question.
