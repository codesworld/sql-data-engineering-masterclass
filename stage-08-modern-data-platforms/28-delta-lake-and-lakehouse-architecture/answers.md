# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Build a silver snapshot in a temporary table

```sql
CREATE TEMPORARY TABLE lab28_s AS SELECT seq,oid,op_code,amount
FROM (SELECT e.*,ROW_NUMBER() OVER(PARTITION BY oid
ORDER BY seq DESC) rn
FROM lab_events e) x
WHERE rn=1;
SELECT *
FROM lab28_s
ORDER BY oid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
3  |  10  |  U  |  15
4  |  11  |  D  |  NULL
```

The snapshot retains deletion versions.

## 2. Calculate gold revenue from current live records

```sql
WITH x AS (SELECT e.*,ROW_NUMBER() OVER(PARTITION BY oid
ORDER BY seq DESC) n
FROM lab_events e) SELECT SUM(amount) revenue
FROM x
WHERE n=1 AND op_code<>'D';
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
15
```

Summing event history double counts updates.

## 3. Reconstruct the latest sequence per key at sequence two

```sql
SELECT oid,MAX(seq) latest
FROM lab_events
WHERE seq<=2
GROUP BY oid
ORDER BY oid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
10  |  1
11  |  2
```

Bound history before selecting latest versions.

## 4. Count physical events and logical keys

```sql
SELECT COUNT(*) events_n,COUNT(DISTINCT oid) keys_n
FROM lab_events;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
4  |  2
```

Storage history and live business state differ.
