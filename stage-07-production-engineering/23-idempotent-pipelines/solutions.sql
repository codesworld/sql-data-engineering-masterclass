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

-- 1. Demonstrate an unsafe additive retry from 10 with two increments of 5
-- The unintended extra increment changes the outcome.
CREATE TEMPORARY TABLE lab23_b(v INT);
INSERT INTO lab23_b VALUES(10);
UPDATE lab23_b SET v=v+5;
UPDATE lab23_b SET v=v+5;
SELECT v
FROM lab23_b;

-- 2. Create an order keyed target and upsert the same amount three times
-- One identity remains with value 12.
CREATE TEMPORARY TABLE lab23_c(oid INT PRIMARY KEY,amount INT);
INSERT INTO lab23_c VALUES(1,12),(1,12),(1,12) AS incoming ON DUPLICATE KEY UPDATE amount=incoming.amount;
SELECT *
FROM lab23_c;

-- 3. Reject an older version arriving after a newer one
-- Guard the update by version.
CREATE TEMPORARY TABLE lab23_d(id INT PRIMARY KEY,ver INT);
INSERT INTO lab23_d VALUES(1,5);
UPDATE lab23_d SET ver=3
WHERE id=1 AND ver<3;
SELECT *
FROM lab23_d;

-- 4. Identify the highest sequence per business key
-- Join back on the sequence when the payload is required.
SELECT oid,MAX(seq) latest
FROM lab_events
GROUP BY oid
ORDER BY oid;
