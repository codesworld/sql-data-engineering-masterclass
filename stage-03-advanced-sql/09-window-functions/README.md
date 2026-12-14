# 09 Window Functions

**How do we rank rentals while retaining detail?**

OVER computes a metric for each row. PARTITION BY restarts it by entity. ROW_NUMBER assigns positions, RANK leaves gaps after ties and DENSE_RANK does not. ROWS describes physical positions while RANGE can include peers.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [sakila](../../datasets/sakila/README.md). Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Number rentals within each customer

```sql
SELECT customer_id,rental_id,ROW_NUMBER() OVER(PARTITION BY customer_id
ORDER BY rental_date,rental_id) AS pos
FROM rental
ORDER BY customer_id,pos
LIMIT 10;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  76  |  1
1  |  573  |  2
1  |  1185  |  3
1  |  1422  |  4
```

Partitioning retains rental detail.

## 2. Compare film price ranks

```sql
SELECT film_id,rental_rate,RANK() OVER(ORDER BY rental_rate DESC) AS r,DENSE_RANK() OVER(ORDER BY rental_rate DESC) AS dr
FROM film
ORDER BY r,film_id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
2  |  4.99  |  1  |  1
7  |  4.99  |  1  |  1
8  |  4.99  |  1  |  1
10  |  4.99  |  1  |  1
```

Inspect the first change of price.

## Common pitfall

**Why add a tie-breaker to ROW_NUMBER?** Equal timestamps otherwise permit multiple valid winners. Keep the tie-breaker out of a price rank if equal prices must share rank.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. The first frames contain fewer than three rows.
