-- Start a fresh MySQL connection for each file.
USE northwind;

-- 1. Find orders with no lines
-- Quarantine or classify empty orders explicitly.
SELECT o.id
FROM orders o
LEFT JOIN order_details d ON d.order_id=o.id
WHERE d.id IS NULL
ORDER BY o.id;

-- 2. Compute net merchandise value with fractional discounts by order
-- Confirm discounts are fractions and round once per order.
SELECT order_id,ROUND(SUM(quantity*unit_price*(1-COALESCE(discount,0))),2) net
FROM order_details
GROUP BY order_id
ORDER BY order_id;

-- 3. Aggregate gross value by customer after line rollup
-- One rolled-up order contributes once.
WITH x AS (SELECT order_id,SUM(quantity*unit_price) gross
FROM order_details
GROUP BY order_id) SELECT o.customer_id,SUM(x.gross) gross
FROM orders o
JOIN x ON x.order_id=o.id
GROUP BY o.customer_id
ORDER BY o.customer_id;

-- 4. Produce customer frequency and recency before July 2006
-- This assumes immediate availability. Production features need ingestion timestamps too.
SELECT customer_id,COUNT(*) frequency_n,DATEDIFF('2006-07-01',MAX(order_date)) recency
FROM orders
WHERE order_date<'2006-07-01'
GROUP BY customer_id
ORDER BY customer_id;
