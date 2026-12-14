# 19 Incremental Loading And Modern Data Engineering

**How can a load capture corrections without skipping ties?**

An incremental load reads changes after a checkpoint. Pair an update timestamp with a stable sequence. CDC can also carry deletes. Use a replay window for late arrivals and advance the checkpoint only after successful publication. Batch and streaming both need durable progress.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). The lab tables are synthetic. Inspect the INSERT statements in [setup.sql](setup.sql) to see all input records. Each file builds its own session-local tables. Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Read events after sequence two

```sql
SELECT *
FROM lab_events
WHERE seq>2
ORDER BY seq;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
3  |  10  |  U  |  15
4  |  11  |  D  |  NULL
```

Sequence is monotonic in this fixture.

## 2. Rank the latest change per order

```sql
SELECT oid,seq,ROW_NUMBER() OVER(PARTITION BY oid
ORDER BY seq DESC) rn
FROM lab_events
ORDER BY oid,rn;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
10  |  3  |  1
10  |  1  |  2
11  |  4  |  1
11  |  2  |  2
```

Collapse multiple changes before applying a merge.

## Common pitfall

**Why is MAX(order_date) unsafe?** An older order may be corrected today. Use source change order or ingestion metadata and reconcile late events.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Persist only after the bounded write succeeds.
