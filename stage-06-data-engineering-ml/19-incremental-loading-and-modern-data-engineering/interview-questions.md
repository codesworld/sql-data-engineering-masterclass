# Interview practice

## Why is MAX(order_date) unsafe?

An older order may be corrected today. Use source change order or ingestion metadata and reconcile late events.

## How can a load capture corrections without skipping ties?

An incremental load reads changes after a checkpoint. Pair an update timestamp with a stable sequence. CDC can also carry deletes. Use a replay window for late arrivals and advance the checkpoint only after successful publication. Batch and streaming both need durable progress.

## Live coding

Calculate the candidate high watermark for a bounded batch ending at 3. Explain how you would check the result.

## 4. Calculate the candidate high watermark for a bounded batch ending at 3

```sql
SELECT MAX(seq)
FROM lab_events
WHERE seq>1 AND seq<=3;
```

Persist only after the bounded write succeeds.
