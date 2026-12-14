# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Find missing required customer_id metadata

```sql
SELECT 'missing customer_id' problem
WHERE NOT EXISTS(SELECT 1
FROM information_schema.columns
WHERE table_schema='northwind' AND table_name='orders' AND column_name='customer_id');
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
(no rows)
```

Missing columns cannot be found by filtering only present ones.

## 2. Expose a stable two-column interface

```sql
SELECT id AS order_id,customer_id
FROM orders
ORDER BY id
LIMIT 5;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
30  |  27
31  |  4
32  |  12
33  |  8
```

Explicit projection protects readers from unrelated additions.

## 3. Report orphaned customer references

```sql
SELECT o.id
FROM orders o
LEFT JOIN customers c ON c.id=o.customer_id
WHERE o.customer_id IS NOT NULL AND c.id IS NULL
ORDER BY o.id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
(no rows)
```

Valid types do not guarantee valid references.

## 4. Count missing dates in actual data

```sql
SELECT COUNT(*)-COUNT(order_date) missing
FROM orders;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
0
```

Metadata and observed completeness answer different questions.
