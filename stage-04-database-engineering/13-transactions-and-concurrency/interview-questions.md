# Interview practice

## When should a deadlock victim retry?

Roll back the whole logical operation and retry with bounded backoff only when replay is safe. A lost connection after commit needs reconciliation first.

## How can two buyers compete safely for one unit?

Atomicity keeps related writes together. Consistency depends on enforced rules. Isolation controls visibility and durability protects commits. InnoDB uses multiple row versions for consistent reads. A locking read can wait for a concurrent writer. Keep transactions short and lock keys in a consistent order.

## Live coding

Set READ COMMITTED for one transaction and read the minimum order ID. Explain how you would check the result.

## 4. Set READ COMMITTED for one transaction and read the minimum order ID

```sql
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
START TRANSACTION;
SELECT MIN(id)
FROM orders;
ROLLBACK;
```

At this level successive consistent reads can see different commits.
