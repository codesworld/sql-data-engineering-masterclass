# 07 Date And Time Functions

**Which orders belong to a reporting period?**

Use inclusive starts and exclusive ends. DATE_ADD advances a calendar interval. DATEDIFF compares calendar dates and TIMESTAMPDIFF counts complete units. Define the reporting timezone before assigning a day. Named zones in CONVERT_TZ require loaded timezone tables.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Inspect source coverage

```sql
SELECT MIN(order_date),MAX(order_date),COUNT(order_date)
FROM orders;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
2006-01-15 00:00:00  |  2006-06-23 00:00:00  |  48
```

Choose dates supported by the source.

## 2. Calculate a promised date seven days after ordering

```sql
SELECT id,order_date,DATE_ADD(order_date,INTERVAL 7 DAY) AS due_date
FROM orders
ORDER BY id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
30  |  2006-01-15 00:00:00  |  2006-01-22 00:00:00
31  |  2006-01-20 00:00:00  |  2006-01-27 00:00:00
32  |  2006-01-22 00:00:00  |  2006-01-29 00:00:00
33  |  2006-01-30 00:00:00  |  2006-02-06 00:00:00
```

Calendar days include weekends.

## Common pitfall

**Why avoid YEAR(order_date) in a range filter?** Direct boundaries allow a conventional index range scan. A function on the indexed column may prevent it. Check the plan.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Missing shipment dates require a separate completeness rule.
