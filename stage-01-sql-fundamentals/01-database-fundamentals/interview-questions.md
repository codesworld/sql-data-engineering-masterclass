# Interview questions and answers

1. **Database versus schema?** In MySQL the terms are synonyms; other engines such as PostgreSQL distinguish them.
2. **Can a table have two primary keys?** One PK constraint, possibly spanning multiple columns; multiple unique constraints are possible.
3. **Must a foreign key be unique or non-null?** Neither by default. Repeated values model multiple children, and NOT NULL is a separate rule.
4. **Is email a suitable primary key?** Only with appropriate business guarantees. It can change or be shared; a surrogate ID and a separately justified uniqueness constraint often work better.
5. **Why DECIMAL for money?** Exact decimal storage at declared precision/scale, unlike binary floating-point approximation. Rounding policy still matters.
6. **What is a junction table?** A membership table between entities. PlaylistTrack's composite key prevents duplicate playlist/track pairs.
7. **Why normalise?** To express dependencies and avoid inconsistent updates, inserts and deletes. Analytical models may deliberately denormalise.
8. **Are AUTO_INCREMENT IDs consecutive?** Not guaranteed; failed inserts, rollbacks and concurrency can leave gaps.
9. **Can ROLLBACK undo every MySQL DDL statement?** No. Many DDL statements implicitly commit.
10. **Data check versus constraint?** A check observes current data; a constraint enforces a rule on subsequent writes. Both contribute to quality.
