# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Quarantine missing keys in a temporary table

```sql
CREATE TEMPORARY TABLE lab24_bad AS SELECT rid,oid,'NO_KEY' reason
FROM lab_raw
WHERE oid IS NULL;
SELECT *
FROM lab24_bad;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
3  |  NULL  |  NO_KEY
```

Keep the source row identifier for repair.

## 2. List retryable runs below three attempts

```sql
SELECT run_id
FROM lab_runs
WHERE state='transient' AND attempts<3
ORDER BY run_id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
2
```

Separate execution failures from validation failures.

## 3. Bound a January backfill by event date

```sql
SELECT oid
FROM lab_src
WHERE sold>='2024-01-01' AND sold<'2024-02-01'
ORDER BY oid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
10
12
```

Pin a source snapshot for reproducible replays.

## 4. Find exhausted retries

```sql
SELECT run_id
FROM lab_runs
WHERE state='transient' AND attempts>=3
ORDER BY run_id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
4
```

Escalate instead of retrying indefinitely.
