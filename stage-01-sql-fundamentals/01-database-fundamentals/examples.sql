-- MySQL 8.0/8.4. Run in a fresh connection after importing Chinook.
USE Chinook;
SELECT VERSION() AS server_version,DATABASE() AS selected_database;
SHOW TABLES;
DESCRIBE Customer;
SHOW CREATE TABLE Customer;
SHOW CREATE TABLE PlaylistTrack;
SELECT COLUMN_NAME,COLUMN_TYPE,IS_NULLABLE,COLUMN_KEY,COLUMN_DEFAULT
FROM information_schema.columns WHERE TABLE_SCHEMA='Chinook' AND TABLE_NAME='Customer'
ORDER BY ORDINAL_POSITION;
-- Inspect constraints; do not infer them from sample values.
SELECT TABLE_NAME,CONSTRAINT_NAME,COLUMN_NAME,ORDINAL_POSITION,
 REFERENCED_TABLE_NAME,REFERENCED_COLUMN_NAME
FROM information_schema.key_column_usage WHERE TABLE_SCHEMA='Chinook'
ORDER BY TABLE_NAME,CONSTRAINT_NAME,ORDINAL_POSITION;
SELECT CustomerId,FirstName,LastName FROM Customer ORDER BY CustomerId LIMIT 5;
SELECT COUNT(*) AS customer_count FROM Customer; -- Classic fixture: 59.
SELECT CAST(123.456 AS DECIMAL(10,2)) AS rounded_value; -- 123.46.
-- A session-local sandbox; no fixture table is modified.
CREATE TEMPORARY TABLE module01_key_demo (
 demo_id INT PRIMARY KEY,email VARCHAR(255) UNIQUE,amount DECIMAL(10,2) NOT NULL
);
INSERT INTO module01_key_demo VALUES(1,NULL,12.30),(2,NULL,0.10);
SELECT * FROM module01_key_demo ORDER BY demo_id;
-- Both NULLs are permitted by the UNIQUE constraint.
DROP TEMPORARY TABLE module01_key_demo;
