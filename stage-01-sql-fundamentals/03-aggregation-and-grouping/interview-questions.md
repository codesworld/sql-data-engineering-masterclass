# Aggregation interview questions and explained answers

1. **COUNT(*), COUNT(Company), COUNT(DISTINCT Country)?** Respectively: all rows, non-NULL company values, distinct non-NULL countries. None tests whether text is valid or blank.
2. **What is the output grain?** The meaning of one result row. GROUP BY Country yields one country per row; adding City changes the grain to a country/city pair.
3. **WHERE versus HAVING?** WHERE filters individual input rows; HAVING filters groups. A minimum invoice amount and minimum total country revenue are different requirements.
4. **For 10, NULL, 20, 0, what is AVG?** 10, because three present values sum to 30. AVG(COALESCE(amount,0)) is 7.5 because it changes the denominator to four.
5. **Empty input versus all-NULL values?** An ungrouped empty aggregate has COUNT(*) = 0; an all-NULL group can have COUNT(*) > 0. Both have COUNT(column) = 0 and SUM/AVG(column) = NULL.
6. **Can COALESCE create groups for missing countries?** No. It can replace a NULL in an existing result row. Missing groups require an explicit domain and other techniques covered later.
7. **Why is COUNT(CASE WHEN condition THEN 1 ELSE 0 END) wrong for conditional counting?** Both outcomes are non-NULL, so all rows are counted. Use SUM with ELSE 0 or COUNT(CASE WHEN condition THEN 1 END).
8. **Can SELECT include an arbitrary InvoiceId when grouping by BillingCountry?** No, it does not identify the group's grain. Keep ONLY_FULL_GROUP_BY enabled and make the result meaningful; do not hide the problem by changing SQL mode.
9. **Does SUM(DISTINCT Total) remove duplicate invoices?** No. It removes repeated numeric totals, even if they belong to different legitimate invoices. Deduplication requires the correct record identity.
10. **Why not sum catalogue prices to measure revenue?** Prices describe products, not sales. Use invoice totals or sold unit price multiplied by sold quantity at the correct grain.
11. **Why might average unit price need weighting?** A line selling ten units should contribute ten times the weight of a line selling one unit. Divide sold value by sold quantity.
12. **Does GROUP BY sort the output?** No ordering guarantee; add ORDER BY. Text grouping and ordering also depend on collation.
13. **Can you average country averages to get the global invoice average?** Not generally: countries can have different invoice counts. Weight each average by its count, or calculate AVG on all relevant invoice rows.
14. **Coding interview:** Solve exercises 09, 12 and 16 while explaining source, grain, filters, metrics and edge cases. SQL answers are in solutions.sql; learner explanation is part of completion.
