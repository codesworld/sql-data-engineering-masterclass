# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Find orders with no lines

```sql
SELECT o.id
FROM orders o
LEFT JOIN order_details d ON d.order_id=o.id
WHERE d.id IS NULL
ORDER BY o.id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
57
59
61
62
```

Quarantine or classify empty orders explicitly.

## 2. Compute net merchandise value with fractional discounts by order

```sql
SELECT order_id,ROUND(SUM(quantity*unit_price*(1-COALESCE(discount,0))),2) net
FROM order_details
GROUP BY order_id
ORDER BY order_id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
30  |  1505
31  |  865
32  |  1190
33  |  276
```

Confirm discounts are fractions and round once per order.

## 3. Aggregate gross value by customer after line rollup

```sql
WITH x AS (SELECT order_id,SUM(quantity*unit_price) gross
FROM order_details
GROUP BY order_id) SELECT o.customer_id,SUM(x.gross) gross
FROM orders o
JOIN x ON x.order_id=o.id
GROUP BY o.customer_id
ORDER BY o.customer_id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  2410.75000000
3  |  2550.00000000
4  |  4949.00000000
6  |  8007.50000000
```

One rolled-up order contributes once.

## 4. Produce customer frequency and recency before July 2006

```sql
SELECT customer_id,COUNT(*) frequency_n,DATEDIFF('2006-07-01',MAX(order_date)) recency
FROM orders
WHERE order_date<'2006-07-01'
GROUP BY customer_id
ORDER BY customer_id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  2  |  38
3  |  3  |  67
4  |  5  |  67
6  |  6  |  8
```

This assumes immediate availability. Production features need ingestion timestamps too.
