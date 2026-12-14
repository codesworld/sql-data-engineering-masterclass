# 12 Database Design And Data Manipulation

**How can a table prevent invalid order lines?**

DDL defines objects and DML changes their rows. Pick a primary key at the intended grain. NOT NULL requires an input and CHECK validates its domain. A view stores a query definition. Procedures expose operations, functions return values and triggers run implicitly on events. Give analysts SELECT on approved views and restrict writes to loaders.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [northwind](../../datasets/northwind/README.md). Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Create a temporary line table and inspect its rules

```sql
CREATE TEMPORARY TABLE lab12_line(id INT PRIMARY KEY,qty INT NOT NULL CHECK(qty>0));
SHOW CREATE TABLE lab12_line;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
lab12_line  |  CREATE TEMPORARY TABLE `lab12_line` (
  `id` int NOT NULL,
  `qty` int NOT NULL,
  PRIMARY KEY (`id`),
```

Temporary objects disappear at disconnect.

## 2. Insert and update a disposable row

```sql
CREATE TEMPORARY TABLE lab12_price(id INT PRIMARY KEY, price DECIMAL(9,2));
INSERT INTO lab12_price VALUES(1,9);
UPDATE lab12_price SET price=10
WHERE id=1;
SELECT *
FROM lab12_price;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  10.00
```

A key predicate limits the update.

## Common pitfall

**Why combine NOT NULL with CHECK?** A CHECK can accept UNKNOWN. A missing quantity can pass a positive-value check unless NULL is forbidden explicitly.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Metadata confirms the deployed relationships.
