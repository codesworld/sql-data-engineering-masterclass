# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Calculate recency in days at February 1 for customers with prior orders

```sql
SELECT cid,DATEDIFF('2024-02-01',MAX(sold)) recency
FROM lab_src
WHERE sold<'2024-02-01'
GROUP BY cid
ORDER BY cid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  31
2  |  22
```

Use the scoring date rather than today.

## 2. Include customers with zero earlier purchases

```sql
SELECT c.cid,COUNT(s.oid) n
FROM lab_customers c
LEFT JOIN lab_src s ON s.cid=c.cid AND s.sold<'2024-02-01'
GROUP BY c.cid
ORDER BY c.cid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  1
2  |  1
3  |  0
```

The cutoff belongs in ON to retain cold-start customers.

## 3. Calculate population z-scores for the complete fixture

```sql
SELECT oid,(amount-AVG(amount) OVER())/NULLIF(STDDEV_POP(amount) OVER(),0) z
FROM lab_src
ORDER BY oid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
10  |  -1.224744871391589
11  |  0
12  |  1.224744871391589
```

Use training-only parameters when applying this in production.

## 4. Create a February purchase flag per customer as a separate label

```sql
SELECT c.cid,MAX(CASE WHEN s.sold>='2024-02-01' AND s.sold<'2024-03-01' THEN 1 ELSE 0 END) label_value
FROM lab_customers c
LEFT JOIN lab_src s USING(cid)
GROUP BY c.cid
ORDER BY c.cid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  1
2  |  0
3  |  0
```

Future outcomes belong in labels and require a mature observation window.
