# Interview practice

## Why avoid retrying an invalid value?

Waiting cannot repair it. Repeated attempts consume resources and hide the need for correction.

## Which failed records should be retried?

Transient transport failures may recover after bounded retries with jitter. Permanent validation failures belong in quarantine with an error code, source key and run ID. Checkpoint durable work and reconcile before a backfill. Preserve the raw input for diagnosis.

## Live coding

Find exhausted retries. Explain how you would check the result.

## 4. Find exhausted retries

```sql
SELECT run_id
FROM lab_runs
WHERE state='transient' AND attempts>=3
ORDER BY run_id;
```

Escalate instead of retrying indefinitely.
