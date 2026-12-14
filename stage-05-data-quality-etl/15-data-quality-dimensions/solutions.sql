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

-- 1. Identify negative amounts
-- Refunds would require a separate business rule.
SELECT rid,amount
FROM lab_raw
WHERE amount<0
ORDER BY rid;

-- 2. Find invalid customer references using lab_customers
-- The parent key is required here.
SELECT r.rid
FROM lab_raw r
LEFT JOIN lab_customers c ON c.cid=r.cid
WHERE c.cid IS NULL
ORDER BY r.rid;

-- 3. Calculate the percentage of populated order IDs
-- Completeness does not imply uniqueness.
SELECT ROUND(100.0*COUNT(oid)/NULLIF(COUNT(*),0),2) pct
FROM lab_raw;

-- 4. Return one reason per violation for missing keys and negative amounts
-- Each physical row is evaluated against both rule names.
SELECT r.rid,rules.reason
FROM lab_raw r CROSS
JOIN (SELECT 'missing' reason
UNION ALL SELECT 'negative') rules
WHERE (rules.reason='missing' AND r.oid IS NULL) OR (rules.reason='negative' AND r.amount<0)
ORDER BY r.rid,rules.reason;
