# 29 Dbt And Analytics Engineering

**How do SQL models become maintainable dependencies?**

A dbt source declares a raw relation. A ref names another model and creates a dependency. Staging normalises inputs, intermediate models implement business rules and marts expose metrics. A singular test selects failing rows. Choose a view for light logic or a table for expensive reusable output.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Define an order staging projection

```sql
SELECT id AS order_id,customer_id,order_date
FROM orders
ORDER BY id
LIMIT 5;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
30  |  27  |  2006-01-15 00:00:00
31  |  4  |  2006-01-20 00:00:00
32  |  12  |  2006-01-22 00:00:00
33  |  8  |  2006-01-30 00:00:00
```

Stable names isolate upstream naming changes.

## 2. Build a customer order mart

```sql
SELECT customer_id,COUNT(*) n
FROM orders
WHERE customer_id IS NOT NULL
GROUP BY customer_id
ORDER BY customer_id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  2
3  |  3
4  |  5
6  |  6
```

Document that missing customer IDs are excluded.

## Common pitfall

**Does unique_key enforce database uniqueness?** It guides incremental matching. Duplicate source keys still require explicit tests and deterministic deduplication.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Late changes may require rebuilding earlier days.


## Extended lab

Open the [standalone dbt project](dbt_course/README.md). It uses a tiny retail seed and DuckDB to practice ref, model dependencies and singular tests without cloud access.
