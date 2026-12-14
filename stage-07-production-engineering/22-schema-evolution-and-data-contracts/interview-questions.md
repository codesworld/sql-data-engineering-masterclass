# Interview practice

## Is widening a decimal always safe?

A downstream store may have narrower precision. Test round trips and overflow before changing producer output.

## How can a producer evolve a schema safely?

A data contract specifies names, types, nullability, keys, semantics, freshness and ownership. Adding an optional column can still break positional consumers. Deploy readers that tolerate both shapes, backfill, validate and only then retire the old field.

## Live coding

Count missing dates in actual data. Explain how you would check the result.

## 4. Count missing dates in actual data

```sql
SELECT COUNT(*)-COUNT(order_date) missing
FROM orders;
```

Metadata and observed completeness answer different questions.
