# Query exercises — no JOINs required

Use Chinook. Do not modify source data. For each answer, explain columns, filters, ordering and edge cases. Save your SQL in a personal practice file and record progress after running it.

## Basic

### 1. Customer contact list
Return every customer’s CustomerId, FirstName, LastName and Email, ordered by CustomerId.



### 2. German customers
Return customer IDs and names for customers in Germany, ordered by CustomerId.



### 3. Premium-priced tracks
Return TrackId, Name and UnitPrice for tracks priced above 0.99. Order by price descending, then TrackId.



### 4. Longest tracks
Return the ten longest tracks with TrackId, Name and Milliseconds. Break ties by TrackId.



### 5. Missing company details
Find customers whose Company is NULL; return IDs and names.



### 6. Market coverage
Return distinct customer countries alphabetically.

## Business practice

### 7. Regional contact campaign
Return CustomerId, Email and Country for customers in USA or Canada, sorted by country and ID.



### 8. Title search
Find tracks whose Name contains love. Return TrackId and Name in ID order.



### 9. Invoice range
List InvoiceId and Total for invoice totals from 10 through 15, including both limits; order by Total and InvoiceId.



### 10. Customer page two
Return CustomerId and Email for the second page of ten customers in CustomerId order.



### 11. A calendar-year extract
Return InvoiceId, InvoiceDate and Total for calendar year 2010. Use an inclusive lower and exclusive upper date bound.



### 12. NULL-aware exclusion
Return customers whose Company is not JetBrains s.r.o., including customers with missing company data. Show CustomerId and Company.

## Interview-style practice

### 13. Interview: operator precedence
Return customers in USA or Canada who also have a populated Company field. Show ID, Country and Company.



### 14. Interview: keyset pagination
Return the next ten tracks after TrackId 100, ordered by TrackId; show ID and Name.



### 15. Interview: distinct combinations
Return distinct Country/City pairs, ordered by Country and City. Explain why this differs from distinct Country.

Before looking at solutions, predict which tasks can return NULL values, which need tie-breakers and which return duplicate-free tuples. No learner completion is recorded yet.

## Answers — open after your attempt

The separate [answer key](answers.md) contains SQL and explanations. The executable version is [solutions.sql](solutions.sql).
