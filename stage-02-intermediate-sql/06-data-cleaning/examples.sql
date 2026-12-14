-- Start a fresh MySQL connection for each file.
USE northwind;

-- 1. Compare raw and cleaned company names
-- Retain the raw value for audit.
SELECT id,company,NULLIF(TRIM(company),'') AS clean_company
FROM customers
ORDER BY id;

-- 2. Show why fallback order matters
-- COALESCE alone would keep a blank.
SELECT COALESCE(NULLIF(TRIM('   '),''),'Unknown') AS label;
