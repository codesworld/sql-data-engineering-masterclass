# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Identify negative amounts

```sql
SELECT rid,amount
FROM lab_raw
WHERE amount<0
ORDER BY rid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
4  |  -4.00
```

Refunds would require a separate business rule.

## 2. Find invalid customer references using lab_customers

```sql
SELECT r.rid
FROM lab_raw r
LEFT JOIN lab_customers c ON c.cid=r.cid
WHERE c.cid IS NULL
ORDER BY r.rid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
4
```

The parent key is required here.

## 3. Calculate the percentage of populated order IDs

```sql
SELECT ROUND(100.0*COUNT(oid)/NULLIF(COUNT(*),0),2) pct
FROM lab_raw;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
75.00
```

Completeness does not imply uniqueness.

## 4. Return one reason per violation for missing keys and negative amounts

```sql
SELECT r.rid,rules.reason
FROM lab_raw r CROSS
JOIN (SELECT 'missing' reason
UNION ALL SELECT 'negative') rules
WHERE (rules.reason='missing' AND r.oid IS NULL) OR (rules.reason='negative' AND r.amount<0)
ORDER BY r.rid,rules.reason;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
3  |  missing
4  |  negative
```

Each physical row is evaluated against both rule names.
