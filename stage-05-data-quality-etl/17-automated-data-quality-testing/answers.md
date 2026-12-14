# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Write a negative revenue test on the curated source

```sql
SELECT oid
FROM lab_src
WHERE amount<0 OR amount IS NULL;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
(no rows)
```

A separate NULL condition prevents unknown comparisons passing silently.

## 2. Write a deliberately failing raw-key test

```sql
SELECT rid
FROM lab_raw
WHERE oid IS NULL;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
3
```

Use the known bad row as a negative control.

## 3. Assert the fixture has exactly three curated orders

```sql
SELECT COUNT(*) observed
FROM lab_src
HAVING COUNT(*)<>3;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
(no rows)
```

Pin counts only for fixed fixtures.

## 4. Return source keys missing from the target for a blocking gate

```sql
SELECT s.oid
FROM lab_src s
LEFT JOIN lab_tgt t USING(oid)
WHERE t.oid IS NULL;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
12
```

The intentionally incomplete target must fail publication.
