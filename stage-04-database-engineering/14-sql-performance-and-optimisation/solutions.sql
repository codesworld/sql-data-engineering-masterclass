-- Start a fresh MySQL connection for each file.
USE employees;

-- 1. Explain a bounded salary-history range for employee 10001 after 1995
-- Equality on the leading column precedes the range.
EXPLAIN SELECT from_date
FROM salaries
WHERE emp_no=10001 AND from_date>='1996-01-01';

-- 2. Contrast a filter on the second column alone
-- The leading key is unconstrained. Inspect the actual plan.
EXPLAIN SELECT emp_no
FROM salaries
WHERE from_date='1996-01-01';

-- 3. Measure a selective read with runtime statistics
-- Timing varies. Compare actual rows with estimates.
EXPLAIN ANALYZE SELECT salary
FROM salaries
WHERE emp_no=10001;

-- 4. Rewrite YEAR(hire_date)=1990 using boundaries and inspect the plan
-- A searchable predicate cannot create a missing index.
EXPLAIN SELECT emp_no
FROM employees
WHERE hire_date>='1990-01-01' AND hire_date<'1991-01-01';
