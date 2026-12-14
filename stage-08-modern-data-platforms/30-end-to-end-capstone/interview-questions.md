# Interview practice

## What would you investigate if revenue changes after replay?

Compare input versions, join cardinality, discount units and rounding grain. Reconcile by order before examining the final dashboard.

## Can we trace a sales metric back to individual orders?

Declare one fact per order. Preserve source IDs, validate required fields and aggregate lines before joining headers. Publish only when key coverage and monetary reconciliation pass. Store the source window, reject count, release ID and cutoff used for features.

## Live coding

Produce customer frequency and recency before July 2006. Explain how you would check the result.

## 4. Produce customer frequency and recency before July 2006

```sql
SELECT customer_id,COUNT(*) frequency_n,DATEDIFF('2006-07-01',MAX(order_date)) recency
FROM orders
WHERE order_date<'2006-07-01'
GROUP BY customer_id
ORDER BY customer_id;
```

This assumes immediate availability. Production features need ingestion timestamps too.
