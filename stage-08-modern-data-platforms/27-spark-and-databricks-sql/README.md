# 27 Spark And Databricks Sql

**Which operations move rows between workers?**

Spark partitions work across executors. An exchange redistributes data for grouping or joins. A broadcast can replicate a small dimension to avoid moving a large fact table. Check physical plans and runtime metrics for shuffle, skew and spill. The MySQL track reproduces the relational result locally.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). The lab tables are synthetic. Inspect the INSERT statements in [setup.sql](setup.sql) to see all input records. Each file builds its own session-local tables. Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Reduce orders to customer totals

```sql
SELECT cid,SUM(amount) v
FROM lab_src
GROUP BY cid
ORDER BY cid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  30.00
2  |  30.00
```

Distributed partial aggregates can reduce shuffle volume.

## 2. Inspect the local join plan

```sql
EXPLAIN SELECT s.oid,d.region
FROM lab_src s
JOIN lab_dim d ON s.cid=d.cid AND s.sold>=d.valid_from AND s.sold<d.valid_to;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  SIMPLE  |  s  |  NULL  |  ALL  |  NULL  |  NULL  |  NULL  |  NULL  |  3  |  100.00  |  NULL
1  |  SIMPLE  |  d  |  NULL  |  ALL  |  NULL  |  NULL  |  NULL  |  NULL  |  3  |  33.33  |  Using where; Using join buffer (hash join)
```

A MySQL plan cannot demonstrate a Spark exchange.

## Common pitfall

**Why avoid collecting the entire fact table?** The driver can run out of memory. Aggregate on workers and collect a bounded result.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Window partitions require grouping and ordering by key.


## Extended lab

Run [spark.sql](spark.sql) in a Spark SQL session. Compare its aggregate totals with the MySQL lab. Inspect Exchange, partition counts and physical join strategies. Tiny inputs may be optimised to a local relation.
