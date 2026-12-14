# 13 Transactions And Concurrency

**How can two buyers compete safely for one unit?**

Atomicity keeps related writes together. Consistency depends on enforced rules. Isolation controls visibility and durability protects commits. InnoDB uses multiple row versions for consistent reads. A locking read can wait for a concurrent writer. Keep transactions short and lock keys in a consistent order.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Inspect session defaults

```sql
SELECT @@autocommit,@@transaction_isolation;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  REPEATABLE-READ
```

Defaults vary across connections.

## 2. Roll back an inventory change

```sql
CREATE TEMPORARY TABLE lab13_stock(qty INT) ENGINE=InnoDB;
INSERT INTO lab13_stock VALUES(1);
START TRANSACTION;
UPDATE lab13_stock SET qty=0;
ROLLBACK;
SELECT qty
FROM lab13_stock;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1
```

The initial insert precedes the transaction under autocommit.

## Common pitfall

**When should a deadlock victim retry?** Roll back the whole logical operation and retry with bounded backoff only when replay is safe. A lost connection after commit needs reconciliation first.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. At this level successive consistent reads can see different commits.


## Extended lab

For a real locking experiment create a shared scratch table with one row in a disposable schema. In session A run `START TRANSACTION` and `SELECT * FROM stock WHERE id=1 FOR UPDATE`. In session B update that row with a guarded decrement. Observe the wait, then roll back A. Confirm B can finish and inspect the affected row count. Temporary tables are private to a session and cannot demonstrate this wait.
