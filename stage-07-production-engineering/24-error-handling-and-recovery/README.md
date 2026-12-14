# 24 Error Handling And Recovery

**Which failed records should be retried?**

Transient transport failures may recover after bounded retries with jitter. Permanent validation failures belong in quarantine with an error code, source key and run ID. Checkpoint durable work and reconcile before a backfill. Preserve the raw input for diagnosis.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). The lab tables are synthetic. Inspect the INSERT statements in [setup.sql](setup.sql) to see all input records. Each file builds its own session-local tables. Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Classify invalid records by first failure

```sql
SELECT rid,CASE WHEN oid IS NULL THEN 'NO_KEY' WHEN amount<0 THEN 'NEGATIVE' ELSE 'REVIEW' END reason
FROM lab_raw
ORDER BY rid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  REVIEW
2  |  REVIEW
3  |  NO_KEY
4  |  NEGATIVE
```

First failure hides later rule violations.

## 2. Compute capped exponential delay for attempt four starting at one second

```sql
SELECT LEAST(30,POWER(2,4-1)) seconds_to_wait;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
8
```

Real systems add jitter and a retry limit.

## Common pitfall

**Why avoid retrying an invalid value?** Waiting cannot repair it. Repeated attempts consume resources and hide the need for correction.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Escalate instead of retrying indefinitely.
