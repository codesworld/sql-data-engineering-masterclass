-- Start a fresh MySQL connection for each file.
USE northwind;

-- 1. Create a unique required SKU and insert A1
-- Uniqueness and presence are separate rules.
CREATE TEMPORARY TABLE lab12_sku(sku VARCHAR(20) NOT NULL UNIQUE);
INSERT INTO lab12_sku VALUES('A1');
SELECT *
FROM lab12_sku;

-- 2. Add a default status to a temporary table and inspect one insert
-- Omitting the status applies its default.
CREATE TEMPORARY TABLE lab12_order(id INT PRIMARY KEY);
ALTER TABLE lab12_order ADD state VARCHAR(12) DEFAULT 'new';
INSERT INTO lab12_order(id) VALUES(1);
SELECT *
FROM lab12_order;

-- 3. Copy product IDs into a temporary table and delete only its smallest ID
-- CREATE AS SELECT does not preserve all source constraints.
CREATE TEMPORARY TABLE lab12_copy AS SELECT id
FROM products;
DELETE
FROM lab12_copy
ORDER BY id
LIMIT 1;
SELECT MIN(id)
FROM lab12_copy;

-- 4. Find declared foreign keys on orders
-- Metadata confirms the deployed relationships.
SELECT column_name,referenced_table_name
FROM information_schema.key_column_usage
WHERE table_schema='northwind' AND table_name='orders' AND referenced_table_name IS NOT NULL
ORDER BY column_name;
