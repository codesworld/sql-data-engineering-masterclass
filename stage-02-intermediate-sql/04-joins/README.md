# 04 Joins

**How do we keep customers with no purchases?**

An INNER JOIN emits matching pairs. A LEFT JOIN also preserves unmatched left rows with NULLs on the right. ON decides which pairs match. WHERE filters the resulting rows. A self join gives two roles to the same table.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [Chinook](../../datasets/chinook/README.md). Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Pair albums with artists

```sql
SELECT a.Title, r.Name
FROM Album a
JOIN Artist r ON r.ArtistId=a.ArtistId
ORDER BY a.AlbumId
LIMIT 5;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
For Those About To Rock We Salute You  |  AC/DC
Balls to the Wall  |  Accept
Restless and Wild  |  Accept
Let There Be Rock  |  AC/DC
```

Album determines the grain because ArtistId identifies one parent.

## 2. Keep all customers and count only invoices above 10

```sql
SELECT c.CustomerId,COUNT(i.InvoiceId) AS purchases
FROM Customer c
LEFT JOIN Invoice i ON i.CustomerId=c.CustomerId AND i.Total>10
GROUP BY c.CustomerId
ORDER BY c.CustomerId;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  1
2  |  1
3  |  1
4  |  1
```

The threshold belongs in ON. COUNT(*) would count the unmatched placeholder.

## Common pitfall

**Why can sales triple after a join?** An invoice with three lines creates three copies of its header. Sum line values or aggregate the lines to invoice grain first. SUM(DISTINCT Total) would lose different invoices with equal totals.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Only line values are additive at this grain.
