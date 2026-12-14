# Roadmap — 30 modules across 8 stages

Modules 01–20 follow the original syllabus. Modules 21–30 reflect a reconstruction of the agreed production and platform topics and are ready for review. Estimated duration: 120–150 hours, flexible.

| Module | Stage | Topic |
|---|---|---|
| 01 | 1 | [Database Fundamentals](stage-01-sql-fundamentals/01-database-fundamentals/README.md) |
| 02 | 1 | [Retrieval and Filtering](stage-01-sql-fundamentals/02-retrieval-and-filtering/README.md) |
| 03 | 1 | [Aggregation and Grouping](stage-01-sql-fundamentals/03-aggregation-and-grouping/README.md) |
| 04 | 2 | [Joins](stage-02-intermediate-sql/04-joins/README.md) |
| 05 | 2 | [Subqueries and Set Operations](stage-02-intermediate-sql/05-subqueries-and-set-operations/README.md) |
| 06 | 2 | [Data Cleaning](stage-02-intermediate-sql/06-data-cleaning/README.md) |
| 07 | 2 | [Date and Time Functions](stage-02-intermediate-sql/07-date-and-time-functions/README.md) |
| 08 | 3 | [Common Table Expressions](stage-03-advanced-sql/08-common-table-expressions/README.md) |
| 09 | 3 | [Window Functions](stage-03-advanced-sql/09-window-functions/README.md) |
| 10 | 3 | [Advanced Analytical SQL](stage-03-advanced-sql/10-advanced-analytical-sql/README.md) |
| 11 | 3 | [Advanced Aggregation and Complex Data](stage-03-advanced-sql/11-advanced-aggregation-and-complex-data/README.md) |
| 12 | 4 | [Database Design and Data Manipulation](stage-04-database-engineering/12-database-design-and-data-manipulation/README.md) |
| 13 | 4 | [Transactions and Concurrency](stage-04-database-engineering/13-transactions-and-concurrency/README.md) |
| 14 | 4 | [SQL Performance and Optimisation](stage-04-database-engineering/14-sql-performance-and-optimisation/README.md) |
| 15 | 5 | [Data Quality Dimensions](stage-05-data-quality-etl/15-data-quality-dimensions/README.md) |
| 16 | 5 | [ETL Testing and Reconciliation](stage-05-data-quality-etl/16-etl-testing-and-reconciliation/README.md) |
| 17 | 5 | [Automated Data Quality Testing](stage-05-data-quality-etl/17-automated-data-quality-testing/README.md) |
| 18 | 6 | [Data Warehousing](stage-06-data-engineering-ml/18-data-warehousing/README.md) |
| 19 | 6 | [Incremental Loading and Modern Data Engineering](stage-06-data-engineering-ml/19-incremental-loading-and-modern-data-engineering/README.md) |
| 20 | 6 | [SQL for Data Science and Machine Learning](stage-06-data-engineering-ml/20-sql-for-data-science-and-machine-learning/README.md) |
| 21 | 7 | [Partitioning at Scale](stage-07-production-engineering/21-partitioning-at-scale/README.md) |
| 22 | 7 | [Schema Evolution and Data Contracts](stage-07-production-engineering/22-schema-evolution-and-data-contracts/README.md) |
| 23 | 7 | [Idempotent Pipelines](stage-07-production-engineering/23-idempotent-pipelines/README.md) |
| 24 | 7 | [Error Handling and Recovery](stage-07-production-engineering/24-error-handling-and-recovery/README.md) |
| 25 | 7 | [Monitoring and Observability](stage-07-production-engineering/25-monitoring-and-observability/README.md) |
| 26 | 7 | [Orchestration and CI-CD](stage-07-production-engineering/26-orchestration-and-ci-cd/README.md) |
| 27 | 8 | [Spark and Databricks SQL](stage-08-modern-data-platforms/27-spark-and-databricks-sql/README.md) |
| 28 | 8 | [Delta Lake and Lakehouse Architecture](stage-08-modern-data-platforms/28-delta-lake-and-lakehouse-architecture/README.md) |
| 29 | 8 | [dbt and Analytics Engineering](stage-08-modern-data-platforms/29-dbt-and-analytics-engineering/README.md) |
| 30 | 8 | [End-to-End Capstone](stage-08-modern-data-platforms/30-end-to-end-capstone/README.md) |

## Dataset sequence
1. Chinook: stages 1–3, fundamentals and analytical queries.
2. Northwind: introduced in stage 2, then business analytics and ETL through stage 8.
3. Sakila: stage 3, advanced analytical SQL.
4. Employees: stages 3–4, indexes and performance.
5. Custom staging: stages 5–7, dirty data, rejects and reconciliation.
6. Custom warehouse: stages 6–8, dimensional models, CDC and SCD.

## Scope commitments
Stage 1 covers objects, keys, types, normalisation, filtering, NULLs and aggregate edge cases. Stage 2 covers join cardinality, correlated queries, set operations, profiling, cleaning, deduplication, dates and time zones. Stage 3 covers recursive CTEs, window frames, cohorts, retention, pivots and JSON. Stage 4 covers DDL/DML, permissions, ACID, isolation, indexes and execution plans. Stage 5 covers quality dimensions, source-to-target reconciliation and Python/pytest/dbt test automation. Stage 6 covers grain, facts, dimensions, SCD, watermarks, CDC, late data and point-in-time ML features. Stage 7 covers pruning/skew, contracts, retry safety, recovery, backfills, lineage, freshness and CI/CD. Stage 8 integrates distributed SQL, Delta Lake, bronze/silver/gold, dbt and the capstone.

MySQL 8.4 LTS is the target. FULL OUTER JOIN, MERGE, CUBE and GROUPING SETS need a labelled alternative dialect or MySQL rewrite. Platform-specific examples will be labelled explicitly.

## Teaching and assessment standard
Treat each module as a course lesson: conceptual database foundations, runnable worked examples, independent SQL practice, business problems, edge cases and interview preparation. Start single-table queries in Module 02, aggregation in Module 03 and JOINs in Module 04. Do not silently require untaught topics. Record learner practice separately from assistant verification and authored materials.
