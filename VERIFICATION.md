# Execution record

Local compatibility run on 14 December 2026 using MySQL Community Server 8.0.40 in a dedicated temporary instance. The instance was shut down after testing. No existing database was replaced. No connection credentials are stored in this project.

## Observed results

| Check | Observed |
|---|---|
| Chinook | 11 tables, 59 customers, 275 artists, 347 albums, 3,503 tracks, 412 invoices, 2,240 lines and zero orphan albums |
| MyWind Northwind | 48 orders |
| Sakila | 16,044 rentals |
| Employees | 300,024 employees |
| Core scripts | 30 examples, 30 solutions and 27 module setup files executed successfully in separate sessions. Result markers separated exercise output. |
| Additional checks | Four dataset verification files and two synthetic setup scripts ran successfully. |
| Partition lab | The filtered plan selected y2024. The comparison scanned all three partitions. |
| Quality gate | Module 26 ran the three Module 17 pytest checks successfully using SQLAlchemy and PyMySQL. |
| Capstone | 48 source orders = 39 accepted + 9 rejected. Both accepted fact and mart totals were 68,137. Eight empty orders and two invalid line rows were flagged. Reject counts use distinct orders. |

Module 16 intentionally compares two three-row datasets worth 60 each. The target lacks order 12, includes unexpected order 13 and changes the amounts for 10 and 11. This illustrates why total agreement alone is insufficient.

Execution checks catch SQL errors. They do not prove every business assumption or guarantee identical timings and plans on other systems. The first four output rows at most are shown for each worked query and answer in Modules 04–30. Sample order can vary without explicit sorting. The target MySQL 8.4 environment, separate Spark, Databricks Delta and dbt labs, two-session contention and hosted CI were not executed. SVG structure was checked without a full rendered review. Learner practice remains separate.
