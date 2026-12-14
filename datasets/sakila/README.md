# Sakila

[Original distribution](https://dev.mysql.com/doc/sakila/en/sakila-installation.html)

See the copyright and terms in the upstream SQL headers.

The local working copy includes the extracted raw files. Fresh clones can run `python datasets/fetch.py sakila` from the repository root. Files are checked against [SHA-256 hashes](../sources.json) before extraction. If upstream changes, review the release before updating hashes.

Use a disposable MySQL server. Upstream scripts can drop existing schemas. Never run them on a shared server. From datasets/sakila/raw load sakila-schema.sql then sakila-data.sql. Run each script with the classic mysql client using SOURCE followed by the filename. For Employees change the working directory before opening the client.

Check setup with [verification.sql](verification.sql).
