# 22 Schema Evolution And Data Contracts

**How can a producer evolve a schema safely?**

A data contract specifies names, types, nullability, keys, semantics, freshness and ownership. Adding an optional column can still break positional consumers. Deploy readers that tolerate both shapes, backfill, validate and only then retire the old field.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Inspect the orders contract

```sql
SELECT column_name,column_type,is_nullable
FROM information_schema.columns
WHERE table_schema='northwind' AND table_name='orders'
ORDER BY ordinal_position;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
id  |  int  |  NO
employee_id  |  int  |  YES
customer_id  |  int  |  YES
order_date  |  datetime  |  YES
```

Capture the expected schema in version control.

## 2. Check that order ID is a required integer

```sql
SELECT COUNT(*) matches_found
FROM information_schema.columns
WHERE table_schema='northwind' AND table_name='orders' AND column_name='id' AND data_type='int' AND is_nullable='NO';
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1
```

Expect exactly one match.

## Common pitfall

**Is widening a decimal always safe?** A downstream store may have narrower precision. Test round trips and overflow before changing producer output.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Metadata and observed completeness answer different questions.
