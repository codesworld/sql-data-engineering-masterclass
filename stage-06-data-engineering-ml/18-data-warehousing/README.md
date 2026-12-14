# 18 Data Warehousing

**What does a warehouse fact row represent?**

Declare grain before keys. A fact holds measures and dimension references. A star joins facts directly to dimensions. A snowflake normalises parts of the dimensions. Type 0 retains the original value, Type 1 overwrites, Type 2 versions rows and Type 3 keeps a previous attribute.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). The lab tables are synthetic. Inspect the INSERT statements in [setup.sql](setup.sql) to see all input records. Each file builds its own session-local tables. Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Resolve customer versions as of sale

```sql
SELECT s.oid,d.sk,d.region
FROM lab_src s
JOIN lab_dim d ON s.cid=d.cid AND s.sold>=d.valid_from AND s.sold<d.valid_to
ORDER BY s.oid;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
10  |  1  |  East
11  |  2  |  West
12  |  3  |  East
```

Half-open intervals keep the boundary unambiguous.

## 2. Inspect the order fact grain

```sql
SELECT COUNT(*) n,COUNT(DISTINCT oid) distinct_orders
FROM lab_fact;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
3  |  3
```

One row per order is the declared grain.

## Common pitfall

**Why use surrogate keys for historical customers?** A business key identifies the customer across time. A surrogate key identifies a particular version for the event date.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. The sentinel is an explicit convention of this fixture.
