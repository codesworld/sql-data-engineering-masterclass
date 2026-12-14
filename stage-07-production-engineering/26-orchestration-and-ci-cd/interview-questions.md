# Interview practice

## What if two runs overlap?

Use a run key and a lease or transactional publish marker. Reject stale writers and avoid advancing a shared watermark out of order.

## When is a batch safe to publish?

A dependency graph orders extract, transform, test and publish. Block descendants when required tasks fail. CI runs isolated checks for a proposed change. Deployment promotes a tested version with environment-specific credentials and a rollback path.

## Live coding

Report the last successful run by finish time. Explain how you would check the result.

## 4. Report the last successful run by finish time

```sql
SELECT run_id
FROM lab_runs
WHERE state='ok'
ORDER BY finished DESC,run_id DESC
LIMIT 1;
```

Use a durable run identifier for lineage.
