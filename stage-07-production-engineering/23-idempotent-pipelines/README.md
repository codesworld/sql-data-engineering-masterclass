# 23 Idempotent Pipelines

**What must remain unchanged after a retry?**

Idempotence means repeating the same input leads to the same intended state. Deduplicate by business key and version before writing. A unique key rejects duplicate identities but cannot choose the newest value alone. Commit target state and progress together when possible.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). The lab tables are synthetic. Inspect the INSERT statements in [setup.sql](setup.sql) to see all input records. Each file builds its own session-local tables. Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Show repeated event identities

```sql
SELECT oid,COUNT(*) n
FROM lab_events
GROUP BY oid
HAVING COUNT(*)>1
ORDER BY oid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
10  |  2
11  |  2
```

One order may have several versions.

## 2. Apply a replacement twice

```sql
CREATE TEMPORARY TABLE lab23_a(id INT PRIMARY KEY,v INT);
INSERT INTO lab23_a VALUES(1,10);
UPDATE lab23_a SET v=15
WHERE id=1;
UPDATE lab23_a SET v=15
WHERE id=1;
SELECT *
FROM lab23_a;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  15
```

A constant replacement converges.

## Common pitfall

**Why can blindly skipping existing keys lose data?** A legitimate correction reuses an existing identity. Compare versions and process updates as well as inserts.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Join back on the sequence when the payload is required.
