# 26 Orchestration And Ci Cd

**When is a batch safe to publish?**

A dependency graph orders extract, transform, test and publish. Block descendants when required tasks fail. CI runs isolated checks for a proposed change. Deployment promotes a tested version with environment-specific credentials and a rollback path.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). The lab tables are synthetic. Inspect the INSERT statements in [setup.sql](setup.sql) to see all input records. Each file builds its own session-local tables. Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Compute readiness from failed runs

```sql
SELECT CASE WHEN SUM(state<>'ok')=0 AND COUNT(*)>0 THEN 'publish' ELSE 'block' END decision
FROM lab_runs;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
block
```

This example treats every fixture row as required.

## 2. Find blocking run IDs

```sql
SELECT run_id
FROM lab_runs
WHERE state<>'ok'
ORDER BY run_id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
2
4
```

Report diagnostic keys alongside the decision.

## Common pitfall

**What if two runs overlap?** Use a run key and a lease or transactional publish marker. Reject stale writers and avoid advancing a shared watermark out of order.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Use a durable run identifier for lineage.


## Extended lab

The [local pipeline](pipeline.py) runs the Module 17 quality suite and stops on failure. Configure the Module 17 dependencies and COURSE_DB_URL before running `python pipeline.py`. In CI provision a disposable database per run, inject credentials from the runner secret store and require this job before deployment. No deployment is performed here.
