# Chinook — MySQL setup

Official source: https://github.com/lerocha/chinook-database (MIT; retain the upstream licence). Use the standard Chinook_MySql.sql distribution, with singular PascalCase table names.

## Bundled dataset — no download required
The full user-provided Chinook 1.4.5 SQL file is included at [raw/Chinook_MySql.sql](raw/Chinook_MySql.sql), alongside its [MIT licence](raw/LICENSE.md) and [provenance / SHA-256 manifest](raw/manifest.json). The input file was copied byte-for-byte. Its upstream commit is unknown; the header identifies version 1.4.5. These three files are intentionally eligible for Git tracking.

Run `python datasets/chinook/download.py` from the project root to verify the bundled hashes offline. Despite its historical filename, this helper now only verifies local files.

**Destructive import warning:** the original SQL explicitly starts with `DROP DATABASE IF EXISTS Chinook`. Import it only into a fresh, isolated server or after deliberately deciding to replace a disposable Chinook database. If you already have Chinook, run verification.sql first and do not execute the import. The original SQL is preserved without silent edits.

The MIT licence allows copying and redistribution provided its copyright and permission notice are retained. Keep the licence with the fixture when publishing later. No publication has occurred.

## Isolated MySQL 8.4 setup
Docker Desktop must be running. From the project root:

```powershell
Copy-Item datasets/chinook/.env.example datasets/chinook/.env
# Edit .env and choose a local password.
docker compose --project-directory datasets/chinook up -d
docker compose --project-directory datasets/chinook logs mysql
```

This binds port 3307 to localhost and uses a dedicated named volume. Initial SQL imports only when the volume is empty. Keep the volume when stopping; deleting it deletes the database.

Connect from MySQL Workbench to 127.0.0.1:3307 as root with your .env password. Execute verification.sql, then Module 01 examples.sql. Alternatively:

```powershell
docker compose --project-directory datasets/chinook exec mysql mysql -uroot -p
```

Inside that client:

```sql
SOURCE /course/datasets/chinook/verification.sql;
SOURCE /course/stage-01-sql-fundamentals/01-database-fundamentals/examples.sql;
```

## Existing MySQL
Connect using your own credentials; do not store them in Git. Run SHOW DATABASES first. If Chinook exists, inspect it and run verification.sql without re-importing. Otherwise inspect and execute raw/Chinook_MySql.sql in Workbench. Use a fresh connection for each lesson run. MySQL 8.0 compatibility does not establish MySQL 8.4 verification.

Classic fixture expectations: 11 tables, 59 customers, 275 artists, 347 albums, 3503 tracks, 412 invoices, 2240 invoice lines. A verification FAIL means investigate the version or import; do not delete existing data to fix it.
