# Interview practice

## Can NULL alone identify a subtotal?

A real category can also be NULL. GROUPING distinguishes the synthetic total.

## How do reports combine subtotals and flexible attributes?

WITH ROLLUP adds hierarchical totals in grouping order. GROUPING marks synthetic NULLs. Conditional aggregation pivots known categories into columns. JSON_TABLE projects typed rows from arrays. For arbitrary grouping sets on MySQL combine labelled aggregates using UNION ALL.

## Live coding

Expand two line objects and sum quantities. Explain how you would check the result.

## 4. Expand two line objects and sum quantities

```sql
SELECT SUM(j.qty) units
FROM JSON_TABLE('[{"q":2},{"q":3}]','$[*]' COLUMNS(qty INT PATH '$.q')) j;
```

Typed extraction permits numeric arithmetic.
