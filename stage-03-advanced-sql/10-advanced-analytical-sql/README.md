# 10 Advanced Analytical Sql

**How many customers return the month after acquisition?**

A cohort groups entities by a starting event. Reduce events to one row per customer and active month before counting retention. Compare month starts to avoid partial-month effects. A trailing cohort needs a complete observation window.

![Study summary](assets/summary.svg)

## Lab environment

Use MySQL 8.0.31+ or 8.4 with [sakila](../../datasets/sakila/README.md). Open a fresh connection for [examples.sql](examples.sql) and another for [solutions.sql](solutions.sql). Use autocommit on and disconnect after each batch.

## Walkthrough

## 1. Identify first rental month

```sql
SELECT customer_id,DATE_FORMAT(MIN(rental_date),'%Y-%m-01') AS cohort
FROM rental
GROUP BY customer_id
ORDER BY customer_id;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  2005-05-01
2  |  2005-05-01
3  |  2005-05-01
4  |  2005-06-01
```

The first observed event may precede actual acquisition only if history is incomplete or misdated. Treat it as first observed.

## 2. Build monthly active customers

```sql
SELECT DATE_FORMAT(rental_date,'%Y-%m') AS period,COUNT(DISTINCT customer_id) AS active
FROM rental
GROUP BY period
ORDER BY period;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
2005-05  |  520
2005-06  |  590
2005-07  |  599
2005-08  |  599
```

Repeated rentals contribute once per month.

## Common pitfall

**Why can retention exceed 100 percent?** Counting rental events in the numerator and people in the denominator mixes grains. Count each returning customer once.

## Practice

[Exercises](exercises.md) · [Answer key](answers.md) · [Interview questions](interview-questions.md) · [Roadmap](../../ROADMAP.md)

Explain why the following check matters before moving on. Rank after aggregation.
