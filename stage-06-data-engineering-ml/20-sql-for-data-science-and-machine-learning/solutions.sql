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

-- 1. Calculate recency in days at February 1 for customers with prior orders
-- Use the scoring date rather than today.
SELECT cid,DATEDIFF('2024-02-01',MAX(sold)) recency
FROM lab_src
WHERE sold<'2024-02-01'
GROUP BY cid
ORDER BY cid;

-- 2. Include customers with zero earlier purchases
-- The cutoff belongs in ON to retain cold-start customers.
SELECT c.cid,COUNT(s.oid) n
FROM lab_customers c
LEFT JOIN lab_src s ON s.cid=c.cid AND s.sold<'2024-02-01'
GROUP BY c.cid
ORDER BY c.cid;

-- 3. Calculate population z-scores for the complete fixture
-- Use training-only parameters when applying this in production.
SELECT oid,(amount-AVG(amount) OVER())/NULLIF(STDDEV_POP(amount) OVER(),0) z
FROM lab_src
ORDER BY oid;

-- 4. Create a February purchase flag per customer as a separate label
-- Future outcomes belong in labels and require a mature observation window.
SELECT c.cid,MAX(CASE WHEN s.sold>='2024-02-01' AND s.sold<'2024-03-01' THEN 1 ELSE 0 END) label_value
FROM lab_customers c
LEFT JOIN lab_src s USING(cid)
GROUP BY c.cid
ORDER BY c.cid;
