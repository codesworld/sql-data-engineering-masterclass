# Interview practice

## How do you prove pruning?

Inspect the partitions field in EXPLAIN for equivalent filters. Compare runtime and rows examined on representative data.

## When does partitioning reduce work?

Range partitions separate adjacent dates, list partitions assign explicit categories and hash partitions distribute keys. Pruning skips irrelevant partitions. An index still helps locate rows within a partition. Skew concentrates work and too many partitions add overhead.

## Live coding

Report missing partition dates. Explain how you would check the result.

## 4. Report missing partition dates

```sql
SELECT id
FROM orders
WHERE order_date IS NULL
ORDER BY id;
```

Route missing dates explicitly.
