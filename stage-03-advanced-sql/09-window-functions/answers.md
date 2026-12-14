# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Return the latest rental per customer

```sql
WITH x AS (SELECT customer_id,rental_id,ROW_NUMBER() OVER(PARTITION BY customer_id
ORDER BY rental_date DESC,rental_id DESC) n
FROM rental) SELECT customer_id,rental_id
FROM x
WHERE n=1
ORDER BY customer_id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  15315
2  |  15907
3  |  15619
4  |  15635
```

Filter in the outer query after numbering.

## 2. Show cumulative payments for customer 1

```sql
SELECT payment_id,SUM(amount) OVER(ORDER BY payment_date,payment_id ROWS UNBOUNDED PRECEDING) AS running
FROM payment
WHERE customer_id=1
ORDER BY payment_date,payment_id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  2.99
2  |  3.98
3  |  9.97
4  |  10.96
```

An explicit frame advances one payment at a time.

## 3. Show each previous rental date for customer 1

```sql
SELECT rental_id,rental_date,LAG(rental_date) OVER(ORDER BY rental_date,rental_id) AS prior_date
FROM rental
WHERE customer_id=1
ORDER BY rental_date,rental_id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
76  |  2005-05-25 11:30:37  |  NULL
573  |  2005-05-28 10:35:23  |  2005-05-25 11:30:37
1185  |  2005-06-15 00:54:12  |  2005-05-28 10:35:23
1422  |  2005-06-15 18:02:53  |  2005-06-15 00:54:12
```

The first row has no predecessor.

## 4. Calculate a three-payment moving mean for customer 2

```sql
SELECT payment_id,AVG(amount) OVER(ORDER BY payment_date,payment_id ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving
FROM payment
WHERE customer_id=2
ORDER BY payment_date,payment_id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
33  |  4.990000
34  |  3.990000
35  |  3.656667
36  |  4.323333
```

The first frames contain fewer than three rows.
