# Interview practice

## Why can retention exceed 100 percent?

Counting rental events in the numerator and people in the denominator mixes grains. Count each returning customer once.

## How many customers return the month after acquisition?

A cohort groups entities by a starting event. Reduce events to one row per customer and active month before counting retention. Compare month starts to avoid partial-month effects. A trailing cohort needs a complete observation window.

## Live coding

Rank customers by payment value including ties. Explain how you would check the result.

## 4. Rank customers by payment value including ties

```sql
WITH s AS (SELECT customer_id,SUM(amount) v
FROM payment
GROUP BY customer_id) SELECT customer_id,v,DENSE_RANK() OVER(ORDER BY v DESC) AS position_n
FROM s
ORDER BY v DESC,customer_id;
```

Rank after aggregation.
