# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Normalise city labels and count each group

```sql
SELECT LOWER(TRIM(city)) AS city_key,COUNT(*) AS n
FROM customers
GROUP BY LOWER(TRIM(city))
ORDER BY city_key;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
boise  |  1
boston  |  2
chicago  |  2
denver  |  2
```

Case folding may collapse spelling variants.

## 2. Find duplicate nonblank company keys

```sql
SELECT LOWER(TRIM(company)) AS k,COUNT(*) AS n
FROM customers
WHERE NULLIF(TRIM(company),'') IS NOT NULL
GROUP BY LOWER(TRIM(company))
HAVING COUNT(*)>1
ORDER BY k;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
(no rows)
```

Review candidates before merging.

## 3. Collapse repeated internal whitespace in a sample

```sql
SELECT REGEXP_REPLACE(TRIM('  New    York  '),'[[:space:]]+',' ') AS city;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
New York
```

TRIM alone leaves the middle spaces.

## 4. Report blank or missing cities

```sql
SELECT id,city
FROM customers
WHERE NULLIF(TRIM(city),'') IS NULL
ORDER BY id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
(no rows)
```

A zero-row result is valid.
