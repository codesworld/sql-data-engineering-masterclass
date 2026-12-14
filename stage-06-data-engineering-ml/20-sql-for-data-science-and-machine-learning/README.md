# 20 Sql For Data Science And Machine Learning

**Which facts were available at prediction time?**

A point-in-time feature uses events that occurred and were available before the cutoff. Aggregate to one row per scoring entity. Keep future labels separate. Fit encoders on training data only and monitor missingness and distribution drift after release.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). The lab tables are synthetic. Inspect the INSERT statements in [setup.sql](setup.sql) to see all input records. Each file builds its own session-local tables. Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Count prior orders by customer through January 2024

```sql
SELECT cid,COUNT(*) n
FROM lab_src
WHERE sold<'2024-02-01'
GROUP BY cid
ORDER BY cid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  1
2  |  1
```

The fixture assumes immediate availability.

## 2. Profile monetary spread

```sql
SELECT AVG(amount),STDDEV_POP(amount)
FROM lab_src;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
20.000000  |  8.16496580927726
```

Population and sample deviations use different denominators.

## Common pitfall

**What causes leakage with historical corrections?** An event dated before prediction can arrive later. An event-time filter alone cannot prove historical availability.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Future outcomes belong in labels and require a mature observation window.
