# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Find unexpected target keys

```sql
SELECT oid
FROM lab_tgt
EXCEPT SELECT oid
FROM lab_src;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
13
```

Reverse the direction to find additions.

## 2. Return changed amounts with null-safe equality

```sql
SELECT s.oid,s.amount,t.amount
FROM lab_src s
JOIN lab_tgt t USING(oid)
WHERE NOT(s.amount<=>t.amount)
ORDER BY s.oid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
10  |  10.00  |  12.00
11  |  20.00  |  18.00
```

MySQL null-safe equality handles paired NULLs.

## 3. Emulate full outer key coverage

```sql
SELECT oid,MAX(src) src,MAX(tgt) tgt
FROM (SELECT oid,amount src,NULL tgt
FROM lab_src
UNION ALL SELECT oid,NULL,amount
FROM lab_tgt) x
GROUP BY oid
ORDER BY oid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
10  |  10.00  |  12.00
11  |  20.00  |  18.00
12  |  30.00  |  NULL
13  |  NULL  |  30.00
```

Stack both sides and collapse by unique key. This assumes one row per key on each side.

## 4. Compare counts and sums by customer on the source

```sql
SELECT cid,COUNT(*) n,SUM(amount) v
FROM lab_src
GROUP BY cid
ORDER BY cid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  2  |  30.00
2  |  1  |  30.00
```

Repeat at the target grain before drilling into records.
