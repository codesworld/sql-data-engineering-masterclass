# Employees

[Original distribution](https://github.com/datacharmer/test_db)

The upstream project credits its authors under CC BY-SA 3.0. Keep the upstream README with the local files.

The local working copy includes the extracted raw files. Fresh clones can run `python datasets/fetch.py employees` from the repository root. Files are checked against [SHA-256 hashes](../sources.json) before extraction. If upstream changes, review the release before updating hashes.

Use a disposable MySQL server. Upstream scripts can drop existing schemas. Never run them on a shared server. From datasets/employees/raw load employees.sql from the raw directory using the mysql CLI so its source commands resolve. Run each script with the classic mysql client using SOURCE followed by the filename. For Employees change the working directory before opening the client.

Check setup with [verification.sql](verification.sql).
