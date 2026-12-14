# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Require nonempty source before transform

```sql
SELECT IF(COUNT(*)>0,'ready','block') gate
FROM lab_src;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
ready
```

An empty scheduled batch may need a different contract.

## 2. Gate on missing target orders

```sql
SELECT IF(COUNT(*)=0,'pass','fail') gate
FROM lab_src s
LEFT JOIN lab_tgt t USING(oid)
WHERE t.oid IS NULL;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
fail
```

The deliberately incomplete target blocks promotion.

## 3. Show a rollback of a proposed marker

```sql
CREATE TEMPORARY TABLE lab26_marker(v INT);
INSERT INTO lab26_marker VALUES(1);
START TRANSACTION;
UPDATE lab26_marker SET v=2;
ROLLBACK;
SELECT *
FROM lab26_marker;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1
```

Consumers still see the previous version.

## 4. Report the last successful run by finish time

```sql
SELECT run_id
FROM lab_runs
WHERE state='ok'
ORDER BY finished DESC,run_id DESC
LIMIT 1;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
3
```

Use a durable run identifier for lineage.
