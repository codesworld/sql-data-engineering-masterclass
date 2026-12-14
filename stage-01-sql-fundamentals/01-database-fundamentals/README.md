# 01 — Database Fundamentals

Status: authored; learner practice not completed. Allow 45–60 minutes. Prerequisite: [Chinook setup](../../datasets/chinook/README.md).

## Outcomes
Inspect a schema, distinguish primary and foreign keys, identify cardinality, choose types and explain normalisation. Run examples.sql in a fresh MySQL connection. It reads the fixture and uses only a session-local temporary table for writes.

![Original course infographic](assets/infographic.svg)

## Objects and metadata
In MySQL, DATABASE and SCHEMA are synonyms. A table describes records, a row represents one record and a column one attribute. USE selects the default database; it creates nothing. SHOW TABLES lists objects. DESCRIBE exposes columns. SHOW CREATE TABLE reveals constraints and table options. INFORMATION_SCHEMA is queryable metadata, useful for automated schema checks.

```sql
USE Chinook;
SELECT COLUMN_NAME, COLUMN_TYPE, IS_NULLABLE
FROM information_schema.columns
WHERE TABLE_SCHEMA='Chinook' AND TABLE_NAME='Customer'
ORDER BY ORDINAL_POSITION;
```

Metadata visibility depends on privileges. Table-name case sensitivity depends on server configuration and operating system; preserve exact dataset names.

## Keys and relationships
| Concept | Meaning | Example |
|---|---|---|
| Primary key | Unique, non-null row identity | Customer.CustomerId |
| Foreign key | Reference to a parent key; repeated values allowed | Album.ArtistId → Artist.ArtistId |
| Composite key | Multiple columns identify a row together | PlaylistTrack(PlaylistId, TrackId) |
| Candidate key | Minimal set capable of identifying every row | A guaranteed unique business identifier |
| Surrogate key | Technical identity without business meaning | CustomerId |
| Natural key | Business identifier with an actual uniqueness rule | Hypothetical unique catalogue code |

One table has one primary-key constraint, possibly with multiple columns. A nullable foreign key permits no relationship; NOT NULL is a separate rule. Artist to Album is one-to-many. Playlist to Track is many-to-many through PlaylistTrack. Employee.ReportsTo references Employee itself.

Do not assume Customer.Email is unique because sample values differ. Inspect the constraints. A foreign key does not automatically imply cascading deletion. SHOW CREATE TABLE shows the declared action.

## Types and constraints
INT stores integers. DECIMAL(p,s) stores exact decimals with p total digits and s fractional digits; DECIMAL(10,2) allows eight integer digits. FLOAT/DOUBLE approximate numbers. Money usually needs DECIMAL and an explicit rounding policy. Phone numbers and postal codes are text because leading zeros and formatting matter.

DATE has no time; DATETIME stores date/time; TIMESTAMP has MySQL session-time-zone conversion semantics. BOOLEAN is an alias for TINYINT(1), not automatic enforcement of only 0/1. NOT NULL rejects missing values. A MySQL nullable UNIQUE column can hold multiple NULLs. AUTO_INCREMENT does not promise gap-free IDs. DEFAULT supplies an omitted value, not a repair for invalid data.

## Normalisation
Define one row's grain first. First normal form removes repeating groups and uses values atomic for the model. Second normal form also removes partial dependencies of non-prime attributes on any candidate key. Third normal form requires every non-trivial dependency X → A to have X as a superkey or A as a prime attribute. BCNF requires every non-trivial determinant to be a superkey.

Practical example: OrderLine(OrderId, ProductId, Quantity, ProductName) has a composite key. ProductName depends on ProductId alone, so move it to Product. If Employee stores DepartmentId and DepartmentName, move department details into Department to prevent inconsistent renames. Normalisation reduces update, insert and delete anomalies; it does not guarantee faster analytical queries.

## OLTP, OLAP and SQL categories
Chinook models operational transactions (OLTP). Later warehouse facts and dimensions support analytical workloads (OLAP). These are workload/model concepts, not exclusive labels for particular database products. Denormalisation deliberately repeats data with a maintenance strategy.

DDL defines objects (CREATE/ALTER); DML changes data (INSERT/UPDATE/DELETE); SELECT retrieves it (often called DQL); GRANT/REVOKE manage permissions; COMMIT/ROLLBACK control transactions. These are teaching categories. Many MySQL DDL statements implicitly commit: ROLLBACK is not a universal undo button.

## Practice
Run examples.sql and note the version, counts and constraints. Attempt exercises.md before opening solutions.sql. Use a fresh connection when rerunning. Finish interview-questions.md and record your own evidence in PROGRESS.md. Explain why many albums may share ArtistId while AlbumId identifies one album, and why distinct sample emails are not a uniqueness guarantee.


[Exercises](exercises.md) · [Explained answers](answers.md) · [SQL solutions](solutions.sql)
