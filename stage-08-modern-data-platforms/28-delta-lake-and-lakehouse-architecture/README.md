# 28 Delta Lake And Lakehouse Architecture

**What belongs in bronze, silver and gold?**

Bronze preserves source changes, silver validates and resolves versions, gold exposes business metrics at a declared grain. Delta Lake uses a transaction log to define table snapshots. Retention limits recovery and time travel. A staged SQL table illustrates the logic without simulating Delta guarantees.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). The lab tables are synthetic. Inspect the INSERT statements in [setup.sql](setup.sql) to see all input records. Each file builds its own session-local tables. Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Inspect immutable changes

```sql
SELECT seq,oid,op_code,amount
FROM lab_events
ORDER BY seq;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  10  |  I  |  10
2  |  11  |  I  |  20
3  |  10  |  U  |  15
4  |  11  |  D  |  NULL
```

Sequence defines source order.

## 2. Identify latest versions including deletes

```sql
SELECT oid,MAX(seq) latest
FROM lab_events
GROUP BY oid
ORDER BY oid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
10  |  3
11  |  4
```

Resolve current state before excluding tombstones.

## Common pitfall

**Why retain tombstones?** A late older insert can resurrect a deleted key if the pipeline forgets the latest deletion version.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Storage history and live business state differ.


## Extended lab

[delta.sql](delta.sql) is a separate Databricks lab. Use an empty scratch schema with CREATE TABLE privileges. Run the initial creation once and replay the merge twice. Compare business state, table history and version zero. The table remains available for inspection.
