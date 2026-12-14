-- Start a fresh MySQL connection for each file.
USE employees;

-- 1. Inspect salary index order
-- Read Seq_in_index before proposing an index.
SHOW INDEX
FROM salaries;

-- 2. Check a primary key lookup
-- Check the selected key and estimated rows.
EXPLAIN SELECT *
FROM employees
WHERE emp_no=10001;
