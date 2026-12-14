# 14 Sql Performance And Optimisation

**How do we evaluate an index with evidence?**

An InnoDB primary key organises row storage. Secondary index leaves include the primary key. A composite B-tree supports its leftmost prefixes. A covering index contains everything the query needs. EXPLAIN estimates work and EXPLAIN ANALYZE actually runs the statement.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [employees](../../datasets/employees/README.md). Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Inspect salary index order

```sql
SHOW INDEX
FROM salaries;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
salaries  |  0  |  PRIMARY  |  1  |  emp_no  |  A  |  0  |  NULL  |  NULL  |    |  BTREE  |    |    |  YES  |  NULL
salaries  |  0  |  PRIMARY  |  2  |  from_date  |  A  |  0  |  NULL  |  NULL  |    |  BTREE  |    |    |  YES  |  NULL
```

Read Seq_in_index before proposing an index.

## 2. Check a primary key lookup

```sql
EXPLAIN SELECT *
FROM employees
WHERE emp_no=10001;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  SIMPLE  |  employees  |  NULL  |  const  |  PRIMARY  |  PRIMARY  |  4  |  const  |  1  |  100.00  |  NULL
```

Check the selected key and estimated rows.

## Common pitfall

**Why might a scan beat an index?** A broad filter can require many random row lookups. Compare estimated and actual cardinality, elapsed time and repeated runs under similar cache conditions.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. A searchable predicate cannot create a missing index.
