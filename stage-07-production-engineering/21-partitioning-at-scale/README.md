# 21 Partitioning At Scale

**When does partitioning reduce work?**

Range partitions separate adjacent dates, list partitions assign explicit categories and hash partitions distribute keys. Pruning skips irrelevant partitions. An index still helps locate rows within a partition. Skew concentrates work and too many partitions add overhead.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Inspect physical order table partitions

```sql
SELECT partition_name,partition_method
FROM information_schema.partitions
WHERE table_schema='northwind' AND table_name='orders';
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
NULL  |  NULL
```

A NULL partition name indicates an unpartitioned table.

## 2. Estimate monthly volumes before choosing boundaries

```sql
SELECT DATE_FORMAT(order_date,'%Y-%m') m,COUNT(*) n
FROM orders
GROUP BY m
ORDER BY n DESC,m;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
2006-04  |  17
2006-03  |  8
2006-05  |  8
2006-06  |  8
```

Look for disproportionate months.

## Common pitfall

**How do you prove pruning?** Inspect the partitions field in EXPLAIN for equivalent filters. Compare runtime and rows examined on representative data.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Route missing dates explicitly.


## Extended lab

Run [partition-lab.sql](partition-lab.sql) in a new scratch schema. Compare the partitions column before and after applying the date filter. Every unique key on this table includes the partition column.
