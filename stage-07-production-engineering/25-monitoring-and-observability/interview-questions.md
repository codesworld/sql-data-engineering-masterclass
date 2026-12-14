# Interview practice

## Why is success status insufficient?

A job can process zero records or finish with yesterday’s data. Compare volume and freshness against explicit expectations.

## How would you detect a stale but successful load?

Metrics show trends, logs explain individual attempts and lineage connects inputs to outputs. Distinguish arrival time from event time. An SLI measures service, an SLO sets a target and an SLA documents an external commitment. Alert on actionable violations.

## Live coding

Flag stale data when the latest successful finish is over 30 minutes old or absent. Explain how you would check the result.

## 4. Flag stale data when the latest successful finish is over 30 minutes old or absent

```sql
SELECT CASE WHEN MAX(finished) IS NULL OR MAX(finished)<'2024-02-01 11:30' THEN 'alert' ELSE 'ok' END freshness
FROM lab_runs
WHERE state='ok';
```

The threshold is relative to the fixed noon evaluation time.
