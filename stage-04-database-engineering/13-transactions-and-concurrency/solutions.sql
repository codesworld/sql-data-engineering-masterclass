-- Start a fresh MySQL connection for each file.
USE northwind;

-- 1. Undo only the second change with a savepoint
-- A savepoint is local to its transaction.
CREATE TEMPORARY TABLE lab13_s(v INT);
INSERT INTO lab13_s VALUES(1);
START TRANSACTION;
UPDATE lab13_s SET v=2;
SAVEPOINT keep_two;
UPDATE lab13_s SET v=3;
ROLLBACK TO keep_two;
COMMIT;
SELECT v
FROM lab13_s;

-- 2. Attempt two guarded decrements against one unit
-- The second update changes zero rows. This sequential demonstration does not simulate concurrent sessions.
CREATE TEMPORARY TABLE lab13_q(qty INT);
INSERT INTO lab13_q VALUES(1);
UPDATE lab13_q SET qty=qty-1
WHERE qty>0;
UPDATE lab13_q SET qty=qty-1
WHERE qty>0;
SELECT ROW_COUNT() AS second_write,qty
FROM lab13_q;

-- 3. Read the order count in a read-only transaction
-- Use a consistent snapshot for related reports when the isolation level supports it.
START TRANSACTION READ ONLY;
SELECT COUNT(*)
FROM orders;
COMMIT;

-- 4. Set READ COMMITTED for one transaction and read the minimum order ID
-- At this level successive consistent reads can see different commits.
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
START TRANSACTION;
SELECT MIN(id)
FROM orders;
ROLLBACK;
