# 02 — Retrieval and Filtering

Status: lesson authored; learner practice not completed. Prerequisite: Module 01 and a loaded Chinook database. This module requires no JOIN, GROUP BY, subquery or window-function knowledge.

## Visual lesson summary

![Retrieval and filtering topic summary](assets/retrieval-summary.svg)

Open the SVG directly and zoom in for the full query examples and edge cases.

## Learning outcomes
Turn a business request into a single-table query; select columns, filter rows, handle NULL, sort deterministically and retrieve pages. Read examples.sql, attempt exercises.md, then review solutions.sql and interview-questions.md. Examples ran on MySQL 8.0.40.

## Query shape
```sql
SELECT CustomerId, FirstName, LastName
FROM Customer
WHERE Country = 'Germany'
ORDER BY LastName, CustomerId
LIMIT 10;
```
FROM identifies the input, WHERE filters rows, SELECT chooses output expressions, DISTINCT removes duplicate output tuples, ORDER BY sorts, and LIMIT restricts the result. This is a useful logical model, not the engine's physical execution plan.

## Syntax and edge cases
| Tool | Purpose | Important detail |
|---|---|---|
| SELECT / AS | Columns and output aliases | An alias does not rename a stored column; generally unavailable in WHERE |
| =, <>, >, >= | Comparisons | NULL comparisons produce UNKNOWN |
| AND / OR | Combine conditions | AND takes precedence; use parentheses for intended groups |
| IN | Match one of several values | A NULL in a NOT IN list can cause surprising UNKNOWN results |
| BETWEEN | Inclusive range | For datetime periods prefer >= start AND < next_start |
| LIKE | Text pattern | % matches zero or more characters; _ matches one; case behaviour depends on collation |
| IS NULL | Missing-value check | NULL, empty string and zero are different |
| DISTINCT | Remove duplicate tuples | DISTINCT Country, City differs from DISTINCT Country |
| ORDER BY | Explicit ordering | Add a unique tie-breaker for top-N and pages |
| LIMIT / OFFSET | Row limits and pages | High offsets can be costly; keyset pagination uses the last-seen key |

`WHERE` keeps TRUE rows; FALSE and UNKNOWN are discarded. To retain missing values in an exclusion, include `OR column IS NULL`. Avoid SELECT * in deliverables when the required columns are known. MySQL LIMIT syntax differs from SQL Server TOP and some FETCH syntax.

## From request to query
For each problem, state the source table, output columns, filter, ordering and any limit before writing SQL. Check boundary cases: NULLs, ties, inclusive endpoints and empty results. Explain the result in business language, not just syntax.

The exercises progress from basic queries to business extracts and interview-style reasoning. They are representative practice tasks, not claims about questions asked by a particular employer. Solutions include an explanation; try your own query first. Expected outputs must be recorded after actual MySQL execution.

## Separate answer key

After attempting the exercises, read [answers.md](answers.md) for each SQL answer and explanation. [solutions.sql](solutions.sql) contains the same answers as a runnable SQL batch.
