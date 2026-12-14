# Interview practice

## Can valid data be inaccurate?

A positive amount can pass every domain rule and still differ from the signed invoice.

## Which records should a staging gate reject?

Completeness checks presence, validity checks a domain and uniqueness checks identity. Referential integrity requires a parent. Consistency compares representations, accuracy needs a trusted reference and timeliness compares observed arrival to a deadline. Preserve row identity and all failed rules.

## Live coding

Return one reason per violation for missing keys and negative amounts. Explain how you would check the result.

## 4. Return one reason per violation for missing keys and negative amounts

```sql
SELECT r.rid,rules.reason
FROM lab_raw r CROSS
JOIN (SELECT 'missing' reason
UNION ALL SELECT 'negative') rules
WHERE (rules.reason='missing' AND r.oid IS NULL) OR (rules.reason='negative' AND r.amount<0)
ORDER BY r.rid,rules.reason;
```

Each physical row is evaluated against both rule names.
