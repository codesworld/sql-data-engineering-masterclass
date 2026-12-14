# Interview questions and answers

1. **Why does Company = NULL return no matches?** Equality with NULL is UNKNOWN; WHERE retains only TRUE. Use IS NULL.
2. **Does <> also return missing values?** No. Add OR Company IS NULL if the requirement includes them.
3. **Is DISTINCT Country, City the same as distinct countries?** No: it deduplicates complete country/city pairs.
4. **How do you make a top-ten query reproducible for a fixed dataset?** Define ORDER BY and a unique tie-breaker before LIMIT.
5. **What is wrong with A OR B AND C when C should apply to both A and B?** AND has higher precedence. Use (A OR B) AND C.
6. **Why use a half-open date interval?** It includes every time in the period without depending on timestamp precision at its end.
7. **What can make LIKE '%word%' expensive?** A leading wildcard generally prevents a useful ordinary B-tree prefix lookup; inspect the actual plan later.
8. **OFFSET versus keyset pagination?** OFFSET skips a position count; keyset continues after the last-seen ordered key. Keyset needs a suitable stable ordering and is not a direct arbitrary-page-number lookup.
9. **Can a SELECT alias normally be used in WHERE?** No; repeat the expression or use a later query layer, which is covered in a future module.
10. **Practical interview exercise:** Explain and solve exercises 13–15, including tie-breakers, precedence and tuple uniqueness. Their SQL answers are in solutions.sql.
