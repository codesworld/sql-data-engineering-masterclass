# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Count new customers per cohort

```sql
WITH c AS (SELECT customer_id,DATE_FORMAT(MIN(rental_date),'%Y-%m') cohort
FROM rental
GROUP BY customer_id) SELECT cohort,COUNT(*) n
FROM c
GROUP BY cohort
ORDER BY cohort;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
2005-05  |  520
2005-06  |  78
2005-07  |  1
```

Each customer enters one cohort.

## 2. Calculate next-month returning counts by cohort

```sql
WITH a AS (SELECT DISTINCT customer_id,DATE_FORMAT(rental_date,'%Y-%m-01') m
FROM rental),c AS (SELECT customer_id,MIN(m) m
FROM a
GROUP BY customer_id) SELECT c.m,COUNT(*) size_n,COUNT(a.customer_id) retained
FROM c
LEFT JOIN a ON c.customer_id=a.customer_id AND a.m=DATE_ADD(c.m,INTERVAL 1 MONTH)
GROUP BY c.m
ORDER BY c.m;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
2005-05-01  |  520  |  512
2005-06-01  |  78  |  78
2005-07-01  |  1  |  1
```

A final zero may mean insufficient observation time.

## 3. Calculate days between successive rentals for customer 3

```sql
SELECT rental_id,DATEDIFF(rental_date,LAG(rental_date) OVER(ORDER BY rental_date,rental_id)) AS gap_days
FROM rental
WHERE customer_id=3
ORDER BY rental_date,rental_id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
435  |  NULL
830  |  2
1546  |  18
1726  |  0
```

Two rentals on one date give zero.

## 4. Rank customers by payment value including ties

```sql
WITH s AS (SELECT customer_id,SUM(amount) v
FROM payment
GROUP BY customer_id) SELECT customer_id,v,DENSE_RANK() OVER(ORDER BY v DESC) AS position_n
FROM s
ORDER BY v DESC,customer_id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
526  |  221.55  |  1
148  |  216.54  |  2
144  |  195.58  |  3
137  |  194.61  |  4
```

Rank after aggregation.
