-- Start a fresh MySQL connection for each file.
USE northwind;

-- 1. Create a temporary line table and inspect its rules
-- Temporary objects disappear at disconnect.
CREATE TEMPORARY TABLE lab12_line(id INT PRIMARY KEY,qty INT NOT NULL CHECK(qty>0));
SHOW CREATE TABLE lab12_line;

-- 2. Insert and update a disposable row
-- A key predicate limits the update.
CREATE TEMPORARY TABLE lab12_price(id INT PRIMARY KEY, price DECIMAL(9,2));
INSERT INTO lab12_price VALUES(1,9);
UPDATE lab12_price SET price=10
WHERE id=1;
SELECT *
FROM lab12_price;
