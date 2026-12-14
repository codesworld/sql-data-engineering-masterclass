# Interview practice

## Why combine NOT NULL with CHECK?

A CHECK can accept UNKNOWN. A missing quantity can pass a positive-value check unless NULL is forbidden explicitly.

## How can a table prevent invalid order lines?

DDL defines objects and DML changes their rows. Pick a primary key at the intended grain. NOT NULL requires an input and CHECK validates its domain. A view stores a query definition. Procedures expose operations, functions return values and triggers run implicitly on events. Give analysts SELECT on approved views and restrict writes to loaders.

## Live coding

Find declared foreign keys on orders. Explain how you would check the result.

## 4. Find declared foreign keys on orders

```sql
SELECT column_name,referenced_table_name
FROM information_schema.key_column_usage
WHERE table_schema='northwind' AND table_name='orders' AND referenced_table_name IS NOT NULL
ORDER BY column_name;
```

Metadata confirms the deployed relationships.
