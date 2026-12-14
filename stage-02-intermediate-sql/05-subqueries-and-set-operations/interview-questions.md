# Interview practice

## Why can NOT IN miss every unmatched key?

A NULL in the inner list can make comparisons UNKNOWN. NOT EXISTS expresses the absence of an equal key directly.

## Which customers qualify without duplicating their records?

A scalar subquery supplies one value. A correlated subquery refers to its outer row. EXISTS checks for at least one matching row and avoids multiplying the outer rows. UNION removes duplicate output tuples while UNION ALL preserves them. INTERSECT keeps shared tuples and EXCEPT returns left-only tuples in MySQL 8.0.31 and later.

## Live coding

Find customer countries absent from employees. Explain how you would check the result.

## 4. Find customer countries absent from employees

```sql
SELECT Country
FROM Customer
EXCEPT SELECT Country
FROM Employee
ORDER BY Country;
```

Reversing the branches changes the question.
