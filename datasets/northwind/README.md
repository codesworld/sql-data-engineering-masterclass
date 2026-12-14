# Northwind

[Original distribution](https://github.com/dalers/mywind)

Read the bundled MyWind LICENSE. This variant uses orders, customers and order_details.

The local working copy includes the extracted raw files. Fresh clones can run `python datasets/fetch.py northwind` from the repository root. Files are checked against [SHA-256 hashes](../sources.json) before extraction. If upstream changes, review the release before updating hashes.

Use a disposable MySQL server. Upstream scripts can drop existing schemas. Never run them on a shared server. From datasets/northwind/raw load northwind.sql then northwind-data.sql. Run each script with the classic mysql client using SOURCE followed by the filename. For Employees change the working directory before opening the client.

Check setup with [verification.sql](verification.sql).
