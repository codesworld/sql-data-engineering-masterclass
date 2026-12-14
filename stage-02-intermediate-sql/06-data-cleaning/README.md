# 06 Data Cleaning

**How can a contact export preserve unknown values?**

Profile before transforming. TRIM removes surrounding spaces, NULLIF converts a chosen sentinel to NULL and COALESCE supplies a display fallback. LOWER and UPPER follow character rules. A cleaned string is a comparison candidate, never sufficient evidence to merge people.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Compare raw and cleaned company names

```sql
SELECT id,company,NULLIF(TRIM(company),'') AS clean_company
FROM customers
ORDER BY id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  Company A  |  Company A
2  |  Company B  |  Company B
3  |  Company C  |  Company C
4  |  Company D  |  Company D
```

Retain the raw value for audit.

## 2. Show why fallback order matters

```sql
SELECT COALESCE(NULLIF(TRIM('   '),''),'Unknown') AS label;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
Unknown
```

COALESCE alone would keep a blank.

## Common pitfall

**How do you deduplicate safely?** Define a business key and a deterministic winner. Keep the original row and a rejection reason. A shared email alone may represent a household.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. A zero-row result is valid.
