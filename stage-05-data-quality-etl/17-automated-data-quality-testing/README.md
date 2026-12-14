# 17 Automated Data Quality Testing

**How does a query become an automated test?**

A singular test returns violating rows. Empty output passes only when the input has separately passed a volume check. Run each rule against one snapshot. Distinguish SQL execution errors from data failures and retain the failed keys for triage.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). The lab tables are synthetic. Inspect the INSERT statements in [setup.sql](setup.sql) to see all input records. Each file builds its own session-local tables. Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Return duplicate source keys

```sql
SELECT oid
FROM lab_src
GROUP BY oid
HAVING COUNT(*)>1;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
(no rows)
```

Expect zero violations.

## 2. Expose an empty input as a failure

```sql
SELECT 'empty' failure
FROM lab_src
HAVING COUNT(*)=0;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
(no rows)
```

The aggregate evaluates even for empty input.

## Common pitfall

**What prevents a false green run?** Require a load marker and a minimum volume before row-level tests. Fail the process when a query cannot execute.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. The intentionally incomplete target must fail publication.


## Extended lab

[Automated checks](test_quality.py) use pytest, SQLAlchemy and a MySQL driver such as PyMySQL. Set COURSE_DB_URL in your local environment to an SQLAlchemy connection URL for the isolated Northwind lab. Run `python -m pytest -q test_quality.py`. The negative control requires the intentionally incomplete row. Remove that defect in a scratch copy and confirm the control fails.
