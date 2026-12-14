# 15 Data Quality Dimensions

**Which records should a staging gate reject?**

Completeness checks presence, validity checks a domain and uniqueness checks identity. Referential integrity requires a parent. Consistency compares representations, accuracy needs a trusted reference and timeliness compares observed arrival to a deadline. Preserve row identity and all failed rules.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). The lab tables are synthetic. Inspect the INSERT statements in [setup.sql](setup.sql) to see all input records. Each file builds its own session-local tables. Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Locate incomplete keys

```sql
SELECT rid
FROM lab_raw
WHERE oid IS NULL
ORDER BY rid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
3
```

A physical row ID lets us quarantine an unknown business key.

## 2. Detect duplicate order keys

```sql
SELECT oid,COUNT(*) n
FROM lab_raw
WHERE oid IS NOT NULL
GROUP BY oid
HAVING COUNT(*)>1;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
10  |  2
```

Exclude unknown keys from the duplicate rule.

## Common pitfall

**Can valid data be inaccurate?** A positive amount can pass every domain rule and still differ from the signed invoice.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Each physical row is evaluated against both rule names.
