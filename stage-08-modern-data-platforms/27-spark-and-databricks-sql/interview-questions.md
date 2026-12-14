# Interview practice

## Why avoid collecting the entire fact table?

The driver can run out of memory. Aggregate on workers and collect a bounded result.

## Which operations move rows between workers?

Spark partitions work across executors. An exchange redistributes data for grouping or joins. A broadcast can replicate a small dimension to avoid moving a large fact table. Check physical plans and runtime metrics for shuffle, skew and spill. The MySQL track reproduces the relational result locally.

## Live coding

Show the highest-value order per customer. Explain how you would check the result.

## 4. Show the highest-value order per customer

```sql
WITH x AS (SELECT oid,cid,ROW_NUMBER() OVER(PARTITION BY cid
ORDER BY amount DESC,oid) n
FROM lab_src) SELECT cid,oid
FROM x
WHERE n=1
ORDER BY cid;
```

Window partitions require grouping and ordering by key.
