# 30 End To End Capstone

**Can we trace a sales metric back to individual orders?**

Declare one fact per order. Preserve source IDs, validate required fields and aggregate lines before joining headers. Publish only when key coverage and monetary reconciliation pass. Store the source window, reject count, release ID and cutoff used for features.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Inspect line quantity and unit price coverage

```sql
SELECT COUNT(*) n,COUNT(quantity) q,COUNT(unit_price) p
FROM order_details;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
58  |  58  |  58
```

Missing price requires a policy before arithmetic.

## 2. Calculate gross line value by order

```sql
SELECT order_id,SUM(quantity*unit_price) gross
FROM order_details
GROUP BY order_id
ORDER BY order_id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
30  |  1505.00000000
31  |  865.00000000
32  |  1190.00000000
33  |  276.00000000
```

Gross excludes discounts, tax and freight.

## Common pitfall

**What would you investigate if revenue changes after replay?** Compare input versions, join cardinality, discount units and rounding grain. Reconcile by order before examining the final dashboard.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. This assumes immediate availability. Production features need ingestion timestamps too.


## Extended lab

Run [capstone.sql](capstone.sql) in a fresh connection. Reconcile source orders to accepted plus rejected orders. Confirm fact and gold totals agree. Investigate the rejected order IDs before treating the results as publishable. The capstone uses a full snapshot. Extend it with a durable change feed using Modules 19 and 23. This source lacks a reliable change sequence, so an order-date watermark alone cannot capture all corrections.
