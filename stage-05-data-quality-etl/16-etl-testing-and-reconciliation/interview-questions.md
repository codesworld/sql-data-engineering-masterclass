# Interview practice

## Why compare both directions?

A source-only check can detect losses but misses unexpected target keys. A full comparison needs both sets.

## Can two loads have the same total and still disagree?

Reconcile the same snapshot and grain. Compare keys in both directions, then compare attributes for shared keys. Finally check counts, sums and rejected rows. A checksum is a screening tool and depends on canonical representation.

## Live coding

Compare counts and sums by customer on the source. Explain how you would check the result.

## 4. Compare counts and sums by customer on the source

```sql
SELECT cid,COUNT(*) n,SUM(amount) v
FROM lab_src
GROUP BY cid
ORDER BY cid;
```

Repeat at the target grain before drilling into records.
