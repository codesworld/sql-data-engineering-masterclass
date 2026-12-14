# Interview practice

## Why avoid YEAR(order_date) in a range filter?

Direct boundaries allow a conventional index range scan. A function on the indexed column may prevent it. Check the plan.

## Which orders belong to a reporting period?

Use inclusive starts and exclusive ends. DATE_ADD advances a calendar interval. DATEDIFF compares calendar dates and TIMESTAMPDIFF counts complete units. Define the reporting timezone before assigning a day. Named zones in CONVERT_TZ require loaded timezone tables.

## Live coding

Find orders shipped before placement. Explain how you would check the result.

## 4. Find orders shipped before placement

```sql
SELECT id
FROM orders
WHERE shipped_date<order_date
ORDER BY id;
```

Missing shipment dates require a separate completeness rule.
