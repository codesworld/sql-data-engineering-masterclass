# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Find artists without albums using a subquery

```sql
SELECT ArtistId
FROM Artist r
WHERE NOT EXISTS(SELECT 1
FROM Album a
WHERE a.ArtistId=r.ArtistId)
ORDER BY ArtistId;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
25
26
28
29
```

Compare the result with the anti join in 04.

## 2. Combine customer and employee countries without duplicates

```sql
SELECT Country
FROM Customer UNION SELECT Country
FROM Employee
ORDER BY Country;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
Argentina
Australia
Austria
Belgium
```

Both branches must supply compatible columns.

## 3. Find countries in both populations

```sql
SELECT Country
FROM Customer
INTERSECT SELECT Country
FROM Employee
ORDER BY Country;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
Canada
```

INTERSECT defaults to distinct results.

## 4. Find customer countries absent from employees

```sql
SELECT Country
FROM Customer
EXCEPT SELECT Country
FROM Employee
ORDER BY Country;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
Argentina
Australia
Austria
Belgium
```

Reversing the branches changes the question.
