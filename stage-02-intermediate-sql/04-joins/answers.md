# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. List employees with manager surnames, including the root

```sql
SELECT e.EmployeeId,e.LastName,m.LastName AS manager
FROM Employee e
LEFT JOIN Employee m ON m.EmployeeId=e.ReportsTo
ORDER BY e.EmployeeId;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  Adams  |  NULL
2  |  Edwards  |  Adams
3  |  Peacock  |  Edwards
4  |  Park  |  Edwards
```

The manager alias is nullable.

## 2. Find artists without albums

```sql
SELECT r.ArtistId,r.Name
FROM Artist r
LEFT JOIN Album a ON a.ArtistId=r.ArtistId
WHERE a.AlbumId IS NULL
ORDER BY r.ArtistId;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
25  |  Milton Nascimento & Bebeto
26  |  Azymuth
28  |  João Gilberto
29  |  Bebel Gilberto
```

Test a non-nullable child key.

## 3. Count orders per Northwind customer including zero

```sql
SELECT c.id,COUNT(o.id) AS orders_placed
FROM northwind.customers c
LEFT JOIN northwind.orders o ON o.customer_id=c.id
GROUP BY c.id
ORDER BY c.id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  2
2  |  0
3  |  3
4  |  5
```

The MyWind variant uses lower-case plural names.

## 4. Calculate sold value per customer from lines

```sql
SELECT i.CustomerId,SUM(l.Quantity*l.UnitPrice) AS sold
FROM Invoice i
JOIN InvoiceLine l ON l.InvoiceId=i.InvoiceId
GROUP BY i.CustomerId
ORDER BY sold DESC,i.CustomerId;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
6  |  49.62
26  |  47.62
57  |  46.62
45  |  45.62
```

Only line values are additive at this grain.
