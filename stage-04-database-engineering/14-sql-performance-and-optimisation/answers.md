# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Explain a bounded salary-history range for employee 10001 after 1995

```sql
EXPLAIN SELECT from_date
FROM salaries
WHERE emp_no=10001 AND from_date>='1996-01-01';
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  SIMPLE  |  salaries  |  NULL  |  index  |  PRIMARY  |  PRIMARY  |  7  |  NULL  |  1  |  100.00  |  Using where; Using index
```

Equality on the leading column precedes the range.

## 2. Contrast a filter on the second column alone

```sql
EXPLAIN SELECT emp_no
FROM salaries
WHERE from_date='1996-01-01';
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  SIMPLE  |  salaries  |  NULL  |  index  |  PRIMARY  |  PRIMARY  |  7  |  NULL  |  1  |  100.00  |  Using where; Using index
```

The leading key is unconstrained. Inspect the actual plan.

## 3. Measure a selective read with runtime statistics

```sql
EXPLAIN ANALYZE SELECT salary
FROM salaries
WHERE emp_no=10001;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
-> Index lookup on salaries using PRIMARY (emp_no=10001)  (cost=1.95 rows=17) (actual time=0.0272..0.0352 rows=17 loops=1)

```

Timing varies. Compare actual rows with estimates.

## 4. Rewrite YEAR(hire_date)=1990 using boundaries and inspect the plan

```sql
EXPLAIN SELECT emp_no
FROM employees
WHERE hire_date>='1990-01-01' AND hire_date<'1991-01-01';
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  SIMPLE  |  employees  |  NULL  |  ALL  |  NULL  |  NULL  |  NULL  |  NULL  |  1  |  100.00  |  Using where
```

A searchable predicate cannot create a missing index.
