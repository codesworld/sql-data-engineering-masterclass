# Interview practice

## What causes leakage with historical corrections?

An event dated before prediction can arrive later. An event-time filter alone cannot prove historical availability.

## Which facts were available at prediction time?

A point-in-time feature uses events that occurred and were available before the cutoff. Aggregate to one row per scoring entity. Keep future labels separate. Fit encoders on training data only and monitor missingness and distribution drift after release.

## Live coding

Create a February purchase flag per customer as a separate label. Explain how you would check the result.

## 4. Create a February purchase flag per customer as a separate label

```sql
SELECT c.cid,MAX(CASE WHEN s.sold>='2024-02-01' AND s.sold<'2024-03-01' THEN 1 ELSE 0 END) label_value
FROM lab_customers c
LEFT JOIN lab_src s USING(cid)
GROUP BY c.cid
ORDER BY c.cid;
```

Future outcomes belong in labels and require a mature observation window.
