# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Aggregate revenue by historical region

```sql
SELECT d.region,SUM(f.amount) revenue
FROM lab_fact f
JOIN lab_dim d USING(sk)
GROUP BY d.region
ORDER BY d.region;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
East  |  40.00
West  |  20.00
```

The surrogate key preserves the historical region.

## 2. Find facts without a matching dimension

```sql
SELECT f.oid
FROM lab_fact f
LEFT JOIN lab_dim d USING(sk)
WHERE d.sk IS NULL;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
(no rows)
```

Choose quarantine or an explicit unknown member.

## 3. Detect ambiguous or absent versions per sale

```sql
SELECT s.oid
FROM lab_src s
LEFT JOIN lab_dim d ON s.cid=d.cid AND s.sold>=d.valid_from AND s.sold<d.valid_to
GROUP BY s.oid
HAVING COUNT(d.sk)<>1;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
(no rows)
```

An overlap doubles a fact during lookup.

## 4. Return the open-ended dimension records

```sql
SELECT cid,region
FROM lab_dim
WHERE valid_to='9999-12-31'
ORDER BY cid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  West
2  |  East
```

The sentinel is an explicit convention of this fixture.
