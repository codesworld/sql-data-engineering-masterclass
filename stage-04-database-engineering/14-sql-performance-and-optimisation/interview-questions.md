# Interview practice

## Why might a scan beat an index?

A broad filter can require many random row lookups. Compare estimated and actual cardinality, elapsed time and repeated runs under similar cache conditions.

## How do we evaluate an index with evidence?

An InnoDB primary key organises row storage. Secondary index leaves include the primary key. A composite B-tree supports its leftmost prefixes. A covering index contains everything the query needs. EXPLAIN estimates work and EXPLAIN ANALYZE actually runs the statement.

## Live coding

Rewrite YEAR(hire_date)=1990 using boundaries and inspect the plan. Explain how you would check the result.

## 4. Rewrite YEAR(hire_date)=1990 using boundaries and inspect the plan

```sql
EXPLAIN SELECT emp_no
FROM employees
WHERE hire_date>='1990-01-01' AND hire_date<'1991-01-01';
```

A searchable predicate cannot create a missing index.
