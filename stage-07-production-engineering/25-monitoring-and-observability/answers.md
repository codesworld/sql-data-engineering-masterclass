# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Compute the successful percentage across runs

```sql
SELECT ROUND(100*SUM(state='ok')/NULLIF(COUNT(*),0),2) pct
FROM lab_runs;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
50.00
```

MySQL converts true to one.

## 2. Return successful runs below ten rows

```sql
SELECT run_id
FROM lab_runs
WHERE state='ok' AND rows_out<10
ORDER BY run_id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
3
```

An unusually small successful run warrants investigation.

## 3. Return the last two attempts by finish time

```sql
SELECT run_id,state
FROM lab_runs
ORDER BY finished DESC,run_id DESC
LIMIT 2;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
4  |  transient
3  |  ok
```

A stable key resolves time ties.

## 4. Flag stale data when the latest successful finish is over 30 minutes old or absent

```sql
SELECT CASE WHEN MAX(finished) IS NULL OR MAX(finished)<'2024-02-01 11:30' THEN 'alert' ELSE 'ok' END freshness
FROM lab_runs
WHERE state='ok';
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
alert
```

The threshold is relative to the fixed noon evaluation time.
