# Interview practice

## Why add a tie-breaker to ROW_NUMBER?

Equal timestamps otherwise permit multiple valid winners. Keep the tie-breaker out of a price rank if equal prices must share rank.

## How do we rank rentals while retaining detail?

OVER computes a metric for each row. PARTITION BY restarts it by entity. ROW_NUMBER assigns positions, RANK leaves gaps after ties and DENSE_RANK does not. ROWS describes physical positions while RANGE can include peers.

## Live coding

Calculate a three-payment moving mean for customer 2. Explain how you would check the result.

## 4. Calculate a three-payment moving mean for customer 2

```sql
SELECT payment_id,AVG(amount) OVER(ORDER BY payment_date,payment_id ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving
FROM payment
WHERE customer_id=2
ORDER BY payment_date,payment_id;
```

The first frames contain fewer than three rows.
