-- Spark SQL or Databricks SQL. These views live for this session.
CREATE OR REPLACE TEMP VIEW course_orders AS
SELECT * FROM VALUES (10,1,10),(11,1,20),(12,2,30) AS t(oid,cid,amount);
EXPLAIN FORMATTED SELECT cid,SUM(amount) FROM course_orders GROUP BY cid;
SELECT cid,SUM(amount) AS revenue FROM course_orders GROUP BY cid ORDER BY cid;
-- Each customer contributes 30. Locate Exchange in the plan if present.
SELECT cid,oid FROM (
 SELECT cid,oid,ROW_NUMBER() OVER(PARTITION BY cid ORDER BY amount DESC,oid) AS rn
 FROM course_orders
) ranked WHERE rn=1 ORDER BY cid;
-- Winners are orders 11 and 12.
