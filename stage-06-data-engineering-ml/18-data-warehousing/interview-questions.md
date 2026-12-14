# Interview practice

## Why use surrogate keys for historical customers?

A business key identifies the customer across time. A surrogate key identifies a particular version for the event date.

## What does a warehouse fact row represent?

Declare grain before keys. A fact holds measures and dimension references. A star joins facts directly to dimensions. A snowflake normalises parts of the dimensions. Type 0 retains the original value, Type 1 overwrites, Type 2 versions rows and Type 3 keeps a previous attribute.

## Live coding

Return the open-ended dimension records. Explain how you would check the result.

## 4. Return the open-ended dimension records

```sql
SELECT cid,region
FROM lab_dim
WHERE valid_to='9999-12-31'
ORDER BY cid;
```

The sentinel is an explicit convention of this fixture.
