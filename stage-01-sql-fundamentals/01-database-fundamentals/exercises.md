# Module 01 exercises

Use a fresh connection; preserve the source tables. Record your own observations in PROGRESS.md.

## Basic
1. Show the server version, selected database and all Chinook tables. Count base tables. Classic fixture expectation: 11.
2. Inspect Customer columns in schema order. Which is the primary key? Is Email nullable? Is it constrained as unique?
3. Count customers and return the first five by CustomerId. Why is ORDER BY necessary? Expected count: 59.

## Intermediate
4. List foreign keys with source and parent columns. Explain Artist → Album and Employee → Employee.
5. Inspect PlaylistTrack's primary key in column order. Explain why neither column alone is sufficient.
6. In a temporary table, demonstrate two NULL values in a UNIQUE column and an exact DECIMAL sum of 12.40.

## Advanced
7. Find albums with no parent artist. Expected: zero. Why is this quality check useful even when foreign keys exist?
8. Split OrderLine(OrderId, ProductId, Quantity, ProductName) into suitable tables. State the functional dependency and each table's grain. No permanent DDL required.

Attempt all eight before reviewing solutions; assistant execution does not complete your practice.
