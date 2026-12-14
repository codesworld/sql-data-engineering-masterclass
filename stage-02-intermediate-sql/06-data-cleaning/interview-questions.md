# Interview practice

## How do you deduplicate safely?

Define a business key and a deterministic winner. Keep the original row and a rejection reason. A shared email alone may represent a household.

## How can a contact export preserve unknown values?

Profile before transforming. TRIM removes surrounding spaces, NULLIF converts a chosen sentinel to NULL and COALESCE supplies a display fallback. LOWER and UPPER follow character rules. A cleaned string is a comparison candidate, never sufficient evidence to merge people.

## Live coding

Report blank or missing cities. Explain how you would check the result.

## 4. Report blank or missing cities

```sql
SELECT id,city
FROM customers
WHERE NULLIF(TRIM(city),'') IS NULL
ORDER BY id;
```

A zero-row result is valid.
