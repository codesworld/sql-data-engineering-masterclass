# 16 Etl Testing And Reconciliation

**Can two loads have the same total and still disagree?**

Reconcile the same snapshot and grain. Compare keys in both directions, then compare attributes for shared keys. Finally check counts, sums and rejected rows. A checksum is a screening tool and depends on canonical representation.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). The lab tables are synthetic. Inspect the INSERT statements in [setup.sql](setup.sql) to see all input records. Each file builds its own session-local tables. Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Compare source and target totals

```sql
SELECT 'source' side_name,COUNT(*) n,SUM(amount) v
FROM lab_src
UNION ALL SELECT 'target',COUNT(*),SUM(amount)
FROM lab_tgt;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
source  |  3  |  60.00
target  |  3  |  60.00
```

Equal summaries hide offsetting defects.

## 2. Find missing target keys

```sql
SELECT oid
FROM lab_src
EXCEPT SELECT oid
FROM lab_tgt;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
12
```

Source minus target reveals lost rows.

## Common pitfall

**Why compare both directions?** A source-only check can detect losses but misses unexpected target keys. A full comparison needs both sets.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Repeat at the target grain before drilling into records.
