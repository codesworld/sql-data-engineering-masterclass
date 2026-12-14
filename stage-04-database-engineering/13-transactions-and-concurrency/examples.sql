-- Start a fresh MySQL connection for each file.
USE northwind;

-- 1. Inspect session defaults
-- Defaults vary across connections.
SELECT @@autocommit,@@transaction_isolation;

-- 2. Roll back an inventory change
-- The initial insert precedes the transaction under autocommit.
CREATE TEMPORARY TABLE lab13_stock(qty INT) ENGINE=InnoDB;
INSERT INTO lab13_stock VALUES(1);
START TRANSACTION;
UPDATE lab13_stock SET qty=0;
ROLLBACK;
SELECT qty
FROM lab13_stock;
