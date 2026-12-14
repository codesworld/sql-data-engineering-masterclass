-- Start a fresh MySQL connection for each file.
USE northwind;

-- 1. Inspect the orders contract
-- Capture the expected schema in version control.
SELECT column_name,column_type,is_nullable
FROM information_schema.columns
WHERE table_schema='northwind' AND table_name='orders'
ORDER BY ordinal_position;

-- 2. Check that order ID is a required integer
-- Expect exactly one match.
SELECT COUNT(*) matches_found
FROM information_schema.columns
WHERE table_schema='northwind' AND table_name='orders' AND column_name='id' AND data_type='int' AND is_nullable='NO';
