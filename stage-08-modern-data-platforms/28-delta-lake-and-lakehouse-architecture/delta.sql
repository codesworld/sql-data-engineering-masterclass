-- Databricks SQL with Delta support. Use a NEW scratch schema.
-- Run CREATE only once. Stop if the name already exists.
CREATE TABLE course28_orders (oid INT, seq INT, amount INT, deleted BOOLEAN) USING DELTA;
-- Repeat this MERGE twice. The second run should leave the logical state unchanged.
MERGE INTO course28_orders t
USING (SELECT * FROM VALUES (10,1,10,false),(11,2,20,false),(10,3,15,false),(11,4,NULL,true)
 AS e(oid,seq,amount,deleted) QUALIFY ROW_NUMBER() OVER(PARTITION BY oid ORDER BY seq DESC)=1) s
ON t.oid=s.oid
WHEN MATCHED AND s.seq>t.seq THEN UPDATE SET *
WHEN NOT MATCHED THEN INSERT *;
SELECT SUM(amount) AS live_revenue FROM course28_orders WHERE NOT deleted;
-- Expect 15. Inspect history before choosing a version for time travel.
DESCRIBE HISTORY course28_orders;
SELECT * FROM course28_orders VERSION AS OF 0;
