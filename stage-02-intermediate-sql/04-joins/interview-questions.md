# Interview practice

## Why can sales triple after a join?

An invoice with three lines creates three copies of its header. Sum line values or aggregate the lines to invoice grain first. SUM(DISTINCT Total) would lose different invoices with equal totals.

## How do we keep customers with no purchases?

An INNER JOIN emits matching pairs. A LEFT JOIN also preserves unmatched left rows with NULLs on the right. ON decides which pairs match. WHERE filters the resulting rows. A self join gives two roles to the same table.

## Live coding

Calculate sold value per customer from lines. Explain how you would check the result.

## 4. Calculate sold value per customer from lines

```sql
SELECT i.CustomerId,SUM(l.Quantity*l.UnitPrice) AS sold
FROM Invoice i
JOIN InvoiceLine l ON l.InvoiceId=i.InvoiceId
GROUP BY i.CustomerId
ORDER BY sold DESC,i.CustomerId;
```

Only line values are additive at this grain.
