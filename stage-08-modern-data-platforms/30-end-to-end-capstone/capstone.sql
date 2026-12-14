-- Fresh session. Input is the bundled MyWind variant of Northwind.
USE northwind;
CREATE TEMPORARY TABLE cap_bronze AS
SELECT o.id AS oid,o.customer_id,o.order_date,d.id AS line_id,d.quantity,d.unit_price,d.discount
FROM orders o LEFT JOIN order_details d ON d.order_id=o.id;
CREATE TEMPORARY TABLE cap_classified AS
SELECT b.*, CASE
 WHEN line_id IS NULL THEN 'EMPTY_ORDER'
 WHEN customer_id IS NULL OR order_date IS NULL THEN 'MISSING_HEADER'
 WHEN quantity IS NULL OR quantity<=0 OR unit_price IS NULL OR unit_price<0 THEN 'INVALID_LINE'
 WHEN discount<0 OR discount>1 THEN 'DISCOUNT_RANGE'
 ELSE 'OK' END AS verdict
FROM cap_bronze b;
-- Reject the whole order when even one component is invalid.
CREATE TEMPORARY TABLE cap_reject AS
SELECT DISTINCT oid FROM cap_classified WHERE verdict<>'OK';
CREATE TEMPORARY TABLE cap_fact AS
SELECT c.oid,c.customer_id,c.order_date,ROUND(SUM(c.quantity*c.unit_price*(1-COALESCE(c.discount,0))),2) AS net
FROM cap_classified c LEFT JOIN cap_reject r ON c.oid=r.oid
WHERE r.oid IS NULL GROUP BY c.oid,c.customer_id,c.order_date;
CREATE TEMPORARY TABLE cap_gold AS
SELECT customer_id,COUNT(*) AS orders_n,SUM(net) AS net FROM cap_fact GROUP BY customer_id;
SELECT verdict,COUNT(*) AS rows_n FROM cap_classified GROUP BY verdict ORDER BY verdict;
SELECT (SELECT COUNT(*) FROM orders) AS source_orders,
 (SELECT COUNT(*) FROM cap_fact) AS accepted_orders,(SELECT COUNT(*) FROM cap_reject) AS rejected_orders;
SELECT (SELECT SUM(net) FROM cap_fact) AS fact_net,(SELECT SUM(net) FROM cap_gold) AS gold_net;
SELECT customer_id,COUNT(*) AS prior_orders,SUM(net) AS prior_spend,
 DATEDIFF('2006-07-01',MAX(order_date)) AS recency
FROM cap_fact WHERE order_date<'2006-07-01' GROUP BY customer_id ORDER BY customer_id;
