# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Count orders per calendar month

```sql
SELECT DATE_FORMAT(order_date,'%Y-%m') AS period,COUNT(*) AS n
FROM orders
GROUP BY period
ORDER BY period;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
2006-01  |  4
2006-02  |  3
2006-03  |  8
2006-04  |  17
```

Include year to separate January across years.

## 2. List orders placed in April 2006

```sql
SELECT id,order_date
FROM orders
WHERE order_date>='2006-04-01' AND order_date<'2006-05-01'
ORDER BY order_date,id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
56  |  2006-04-03 00:00:00
46  |  2006-04-05 00:00:00
48  |  2006-04-05 00:00:00
50  |  2006-04-05 00:00:00
```

The upper bound excludes midnight on May 1.

## 3. Compare elapsed hours with dates crossed for a two-minute midnight interval

```sql
SELECT DATEDIFF('2025-01-02 00:01','2025-01-01 23:59') AS days,TIMESTAMPDIFF(HOUR,'2025-01-01 23:59','2025-01-02 00:01') AS hours;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  0
```

One calendar boundary and zero complete hours are consistent.

## 4. Find orders shipped before placement

```sql
SELECT id
FROM orders
WHERE shipped_date<order_date
ORDER BY id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
(no rows)
```

Missing shipment dates require a separate completeness rule.
