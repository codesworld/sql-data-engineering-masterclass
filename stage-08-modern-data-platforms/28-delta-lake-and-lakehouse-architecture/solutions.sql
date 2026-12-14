-- Start a fresh MySQL connection for each file.
USE northwind;
CREATE TEMPORARY TABLE lab_customers(cid INT PRIMARY KEY);
INSERT INTO lab_customers VALUES(1),(2),(3);
CREATE TEMPORARY TABLE lab_raw(rid INT PRIMARY KEY,oid INT,cid INT,amount DECIMAL(10,2));
INSERT INTO lab_raw VALUES(1,10,1,10),(2,10,1,10),(3,NULL,2,9),(4,12,99,-4);
CREATE TEMPORARY TABLE lab_src(oid INT PRIMARY KEY,cid INT,sold DATE,amount DECIMAL(10,2));
INSERT INTO lab_src VALUES(10,1,'2024-01-01',10),(11,1,'2024-02-01',20),(12,2,'2024-01-10',30);
CREATE TEMPORARY TABLE lab_tgt LIKE lab_src;
INSERT INTO lab_tgt VALUES(10,1,'2024-01-01',12),(11,1,'2024-02-01',18),(13,2,'2024-01-10',30);
CREATE TEMPORARY TABLE lab_dim(sk INT PRIMARY KEY,cid INT,region VARCHAR(10),valid_from DATE,valid_to DATE);
INSERT INTO lab_dim VALUES(1,1,'East','2020-01-01','2024-02-01'),(2,1,'West','2024-02-01','9999-12-31'),(3,2,'East','2020-01-01','9999-12-31');
CREATE TEMPORARY TABLE lab_fact AS SELECT oid,sk,amount FROM lab_src s JOIN lab_dim d ON s.cid=d.cid AND s.sold>=d.valid_from AND s.sold<d.valid_to;
CREATE TEMPORARY TABLE lab_events(seq INT PRIMARY KEY,oid INT,op_code CHAR(1),amount INT);
INSERT INTO lab_events VALUES(1,10,'I',10),(2,11,'I',20),(3,10,'U',15),(4,11,'D',NULL);
CREATE TEMPORARY TABLE lab_runs(run_id INT PRIMARY KEY,state VARCHAR(14),attempts INT,finished DATETIME,rows_out INT);
INSERT INTO lab_runs VALUES(1,'ok',1,'2024-02-01 10:00',50),(2,'transient',1,'2024-02-01 10:15',0),(3,'ok',1,'2024-02-01 11:00',5),(4,'transient',3,'2024-02-01 11:30',0);

-- 1. Build a silver snapshot in a temporary table
-- The snapshot retains deletion versions.
CREATE TEMPORARY TABLE lab28_s AS SELECT seq,oid,op_code,amount
FROM (SELECT e.*,ROW_NUMBER() OVER(PARTITION BY oid
ORDER BY seq DESC) rn
FROM lab_events e) x
WHERE rn=1;
SELECT *
FROM lab28_s
ORDER BY oid;

-- 2. Calculate gold revenue from current live records
-- Summing event history double counts updates.
WITH x AS (SELECT e.*,ROW_NUMBER() OVER(PARTITION BY oid
ORDER BY seq DESC) n
FROM lab_events e) SELECT SUM(amount) revenue
FROM x
WHERE n=1 AND op_code<>'D';

-- 3. Reconstruct the latest sequence per key at sequence two
-- Bound history before selecting latest versions.
SELECT oid,MAX(seq) latest
FROM lab_events
WHERE seq<=2
GROUP BY oid
ORDER BY oid;

-- 4. Count physical events and logical keys
-- Storage history and live business state differ.
SELECT COUNT(*) events_n,COUNT(DISTINCT oid) keys_n
FROM lab_events;
