# Interview practice

## Does unique_key enforce database uniqueness?

It guides incremental matching. Duplicate source keys still require explicit tests and deterministic deduplication.

## How do SQL models become maintainable dependencies?

A dbt source declares a raw relation. A ref names another model and creates a dependency. Staging normalises inputs, intermediate models implement business rules and marts expose metrics. A singular test selects failing rows. Choose a view for light logic or a table for expensive reusable output.

## Live coding

Build a daily order mart. Explain how you would check the result.

## 4. Build a daily order mart

```sql
SELECT DATE(order_date) order_day,COUNT(*) n
FROM orders
WHERE order_date IS NOT NULL
GROUP BY order_day
ORDER BY order_day;
```

Late changes may require rebuilding earlier days.
