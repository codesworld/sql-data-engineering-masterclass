# 25 Monitoring And Observability

**How would you detect a stale but successful load?**

Metrics show trends, logs explain individual attempts and lineage connects inputs to outputs. Distinguish arrival time from event time. An SLI measures service, an SLO sets a target and an SLA documents an external commitment. Alert on actionable violations.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). The lab tables are synthetic. Inspect the INSERT statements in [setup.sql](setup.sql) to see all input records. Each file builds its own session-local tables. Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Count runs per status

```sql
SELECT state,COUNT(*) n
FROM lab_runs
GROUP BY state
ORDER BY state;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
ok  |  2
transient  |  2
```

Keep failures in the denominator.

## 2. Measure minutes since the latest successful finish at noon

```sql
SELECT TIMESTAMPDIFF(MINUTE,MAX(finished),'2024-02-01 12:00') age_min
FROM lab_runs
WHERE state='ok';
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
60
```

No successes produce NULL and require an alert.

## Common pitfall

**Why is success status insufficient?** A job can process zero records or finish with yesterday’s data. Compare volume and freshness against explicit expectations.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. The threshold is relative to the fixed noon evaluation time.
