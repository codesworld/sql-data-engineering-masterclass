# SQL Data Engineering Masterclass

Explore a music store, analyse retail orders and build a small sales pipeline. The course includes 30 modules across eight stages. Each module has a lesson, an SVG study guide, worked SQL, independent exercises, a separate answer key, executable solutions and interview practice.

[Course map](ROADMAP.md) · [Practice log](PROGRESS.md) · [Execution evidence](VERIFICATION.md) · [Portfolio briefs](projects/README.md)

## Start with the music store

Use a dedicated MySQL lab. The original database imports can **drop existing schemas**. Never run them against a server holding work you need to preserve. The course targets MySQL 8.4. The local compatibility run used MySQL 8.0.40. Set operations require at least MySQL 8.0.31.

1. Follow [Chinook setup](datasets/chinook/README.md). Its licensed SQL file is included.
2. Start [Database fundamentals](stage-01-sql-fundamentals/01-database-fundamentals/README.md). Open Markdown preview in VS Code with Ctrl+Shift+V.
3. Run examples.sql, solve exercises.md in your own editor, then compare answers.md. Use a fresh connection for solutions.sql. In Modules 04–30, setup.sql prepares individual snippets. The complete scripts already include setup.
4. For the next datasets run `python datasets/fetch.py` from the repository root. This verifies existing local files or retrieves missing files from upstream. It never imports a schema. Follow [Northwind](datasets/northwind/README.md) for Module 04, [Sakila](datasets/sakila/README.md) for Module 09 and [Employees](datasets/employees/README.md) for Module 14. All four schemas should share the same disposable server. The Chinook Compose setup initialises only Chinook.
5. Later MySQL labs build temporary staging and warehouse tables with synthetic examples. Spark, Delta Lake and dbt have separate native exercises in Modules 27–29. The [capstone](stage-08-modern-data-platforms/30-end-to-end-capstone/README.md) runs on Northwind.

## Personal practice

Create a `practice/` folder at the repository root and copy [PROGRESS.md](PROGRESS.md) there. Save your own queries and notes in that folder. Git ignores it so your progress stays on your computer.

## Data and reuse

Chinook is distributed with its [MIT notice](datasets/chinook/raw/LICENSE.md). Other upstream archives stay outside Git and are covered by their own terms. The [source manifest](datasets/sources.json) records the expected file hashes. No course-wide licence has been selected.
