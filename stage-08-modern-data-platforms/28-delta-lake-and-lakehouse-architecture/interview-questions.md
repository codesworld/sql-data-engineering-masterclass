# Interview practice

## Why retain tombstones?

A late older insert can resurrect a deleted key if the pipeline forgets the latest deletion version.

## What belongs in bronze, silver and gold?

Bronze preserves source changes, silver validates and resolves versions, gold exposes business metrics at a declared grain. Delta Lake uses a transaction log to define table snapshots. Retention limits recovery and time travel. A staged SQL table illustrates the logic without simulating Delta guarantees.

## Live coding

Count physical events and logical keys. Explain how you would check the result.

## 4. Count physical events and logical keys

```sql
SELECT COUNT(*) events_n,COUNT(DISTINCT oid) keys_n
FROM lab_events;
```

Storage history and live business state differ.
