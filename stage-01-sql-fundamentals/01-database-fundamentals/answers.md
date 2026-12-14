# Database fundamentals • Answer key

Run [solutions.sql](solutions.sql) in a fresh connection.

## 1. Environment

Use VERSION(), DATABASE() and SHOW TABLES. The bundled schema defines eleven base tables.

## 2. Customer identity

CustomerId is the primary key. Email is required but has no declared unique constraint.

## 3. Stable results

COUNT(*) counts customers. ORDER BY CustomerId makes the five-row sample reproducible.

## 4. Relationships

Album.ArtistId references Artist. Employee.ReportsTo references another employee and can be NULL for a root manager.

## 5. Membership

PlaylistId and TrackId together identify one membership. Each component may repeat.

## 6. Missing values

Both NULL emails pass the nullable UNIQUE constraint. The two decimal amounts sum to 12.40.

## 7. Orphans

Look for a missing parent using LEFT JOIN or NOT EXISTS. Expect zero orphan albums. Imports may have disabled constraint checks. See Module 04 for join syntax.

## 8. Dependencies

Store ProductName once per ProductId. Store Quantity per order/product pair, or introduce a line ID if repeated lines are allowed.

## Executable answers

```sql
-- Run in a fresh MySQL connection; fixture tables remain unchanged.
USE Chinook;
-- 1.
SELECT VERSION(),DATABASE();
SHOW TABLES;
SELECT COUNT(*) AS base_table_count FROM information_schema.tables
WHERE TABLE_SCHEMA='Chinook' AND TABLE_TYPE='BASE TABLE';
-- 2. CustomerId is the PK. Inspect Email nullability and uniqueness explicitly.
SELECT COLUMN_NAME,COLUMN_TYPE,IS_NULLABLE,COLUMN_KEY FROM information_schema.columns
WHERE TABLE_SCHEMA='Chinook' AND TABLE_NAME='Customer' ORDER BY ORDINAL_POSITION;
SHOW CREATE TABLE Customer;
-- 3. Without explicit ordering, physical row order is not guaranteed.
SELECT COUNT(*) AS customer_count FROM Customer;
SELECT CustomerId,FirstName,LastName FROM Customer ORDER BY CustomerId LIMIT 5;
-- 4. Many albums share an artist; an employee may reference a manager.
SELECT TABLE_NAME,COLUMN_NAME,REFERENCED_TABLE_NAME,REFERENCED_COLUMN_NAME
FROM information_schema.key_column_usage
WHERE TABLE_SCHEMA='Chinook' AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME,CONSTRAINT_NAME,ORDINAL_POSITION;
-- 5. The pair identifies membership, not either individual ID.
SELECT COLUMN_NAME,ORDINAL_POSITION FROM information_schema.key_column_usage
WHERE TABLE_SCHEMA='Chinook' AND TABLE_NAME='PlaylistTrack' AND CONSTRAINT_NAME='PRIMARY'
ORDER BY ORDINAL_POSITION;
-- 6. MySQL permits multiple NULLs in a nullable UNIQUE column.
CREATE TEMPORARY TABLE module01_solution_demo(id INT PRIMARY KEY,email VARCHAR(255) UNIQUE,amount DECIMAL(10,2));
INSERT INTO module01_solution_demo VALUES(1,NULL,12.30),(2,NULL,0.10);
SELECT COUNT(*) AS row_count,SUM(amount) AS total FROM module01_solution_demo;
DROP TEMPORARY TABLE module01_solution_demo;
-- 7. Useful after imports where FK checks may have been disabled.
SELECT a.AlbumId,a.ArtistId FROM Album a LEFT JOIN Artist ar ON ar.ArtistId=a.ArtistId
WHERE ar.ArtistId IS NULL;
-- Alternative using NOT EXISTS.
SELECT a.AlbumId,a.ArtistId FROM Album a
WHERE NOT EXISTS(SELECT 1 FROM Artist ar WHERE ar.ArtistId=a.ArtistId);
-- 8. Product(ProductId PK,ProductName): one row per product.
-- OrderLine(OrderId,ProductId,Quantity): one row per order/product pair.
-- ProductId -> ProductName is a partial dependency on the composite key.
-- If an order can repeat a product on separate lines, use an explicit LineId.

```
