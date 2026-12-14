# Interview practice

## What prevents a false green run?

Require a load marker and a minimum volume before row-level tests. Fail the process when a query cannot execute.

## How does a query become an automated test?

A singular test returns violating rows. Empty output passes only when the input has separately passed a volume check. Run each rule against one snapshot. Distinguish SQL execution errors from data failures and retain the failed keys for triage.

## Live coding

Return source keys missing from the target for a blocking gate. Explain how you would check the result.

## 4. Return source keys missing from the target for a blocking gate

```sql
SELECT s.oid
FROM lab_src s
LEFT JOIN lab_tgt t USING(oid)
WHERE t.oid IS NULL;
```

The intentionally incomplete target must fail publication.
