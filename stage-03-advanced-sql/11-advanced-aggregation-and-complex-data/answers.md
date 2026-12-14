# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Pivot G and PG counts into one row

```sql
SELECT SUM(CASE WHEN rating='G' THEN 1 ELSE 0 END) g,SUM(CASE WHEN rating='PG' THEN 1 ELSE 0 END) pg
FROM film;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
178  |  194
```

Other ratings contribute zero.

## 2. Extract the city from a JSON document as text

```sql
SELECT JSON_UNQUOTE(JSON_EXTRACT('{"city":"York"}','$.city')) AS city;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
York
```

JSON strings have quotes until unquoted.

## 3. Calculate subtotal payments by store staff and customer

```sql
SELECT staff_id,customer_id,GROUPING(customer_id) subtotal,SUM(amount) v
FROM payment
GROUP BY staff_id,customer_id WITH ROLLUP;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  1  |  0  |  64.83
1  |  2  |  0  |  60.85
1  |  3  |  0  |  64.86
1  |  4  |  0  |  49.88
```

The first grouping column defines the subtotal level.

## 4. Expand two line objects and sum quantities

```sql
SELECT SUM(j.qty) units
FROM JSON_TABLE('[{"q":2},{"q":3}]','$[*]' COLUMNS(qty INT PATH '$.q')) j;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
5
```

Typed extraction permits numeric arithmetic.
