# Interview practice

## Why can blindly skipping existing keys lose data?

A legitimate correction reuses an existing identity. Compare versions and process updates as well as inserts.

## What must remain unchanged after a retry?

Idempotence means repeating the same input leads to the same intended state. Deduplicate by business key and version before writing. A unique key rejects duplicate identities but cannot choose the newest value alone. Commit target state and progress together when possible.

## Live coding

Identify the highest sequence per business key. Explain how you would check the result.

## 4. Identify the highest sequence per business key

```sql
SELECT oid,MAX(seq) latest
FROM lab_events
GROUP BY oid
ORDER BY oid;
```

Join back on the sequence when the payload is required.
