# Interview practice

## Is a CTE always faster?

The optimiser may merge or materialise a CTE. Compare plans and row counts before drawing a conclusion.

## How can several query steps stay readable?

WITH names a statement-local result. A later CTE can consume an earlier one. A recursive CTE combines a seed with a repeated step and a stop condition. A view persists a definition, while a temporary table stores session data.

## Live coding

Traverse employees from their root and show depth. Explain how you would check the result.

## 4. Traverse employees from their root and show depth

```sql
WITH RECURSIVE team AS (SELECT EmployeeId,0 depth
FROM Employee
WHERE ReportsTo IS NULL
UNION ALL SELECT e.EmployeeId,t.depth+1
FROM Employee e
JOIN team t ON e.ReportsTo=t.EmployeeId
WHERE t.depth<20) SELECT *
FROM team
ORDER BY depth,EmployeeId;
```

Depth limits bound recursion. Audit cycles separately.
