# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Project only keys needed for the join

```sql
SELECT oid,cid
FROM lab_src
ORDER BY oid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
10  |  1
11  |  1
12  |  2
```

Narrow rows reduce transferred bytes.

## 2. Measure skew by customer

```sql
SELECT cid,COUNT(*) n
FROM lab_src
GROUP BY cid
ORDER BY n DESC,cid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  2
2  |  1
```

A large key can dominate a single partition.

## 3. Filter to January before aggregation

```sql
SELECT cid,SUM(amount) v
FROM lab_src
WHERE sold<'2024-02-01' AND sold>='2024-01-01'
GROUP BY cid
ORDER BY cid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  10.00
2  |  30.00
```

Push eligible filters toward the scan.

## 4. Show the highest-value order per customer

```sql
WITH x AS (SELECT oid,cid,ROW_NUMBER() OVER(PARTITION BY cid
ORDER BY amount DESC,oid) n
FROM lab_src) SELECT cid,oid
FROM x
WHERE n=1
ORDER BY cid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  11
2  |  12
```

Window partitions require grouping and ordering by key.
