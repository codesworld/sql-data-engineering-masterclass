USE Chinook;
SELECT VERSION() AS server_version, DATABASE() AS selected_database;
SELECT 'base_tables' AS check_name, COUNT(*) AS actual, 11 AS expected,
 IF(COUNT(*)=11,'PASS','FAIL') AS result FROM information_schema.tables
 WHERE TABLE_SCHEMA='Chinook' AND TABLE_TYPE='BASE TABLE';
SELECT 'Customer' AS table_name,COUNT(*) AS actual,59 AS expected,IF(COUNT(*)=59,'PASS','FAIL') AS result FROM Customer
UNION ALL SELECT 'Artist',COUNT(*),275,IF(COUNT(*)=275,'PASS','FAIL') FROM Artist
UNION ALL SELECT 'Album',COUNT(*),347,IF(COUNT(*)=347,'PASS','FAIL') FROM Album
UNION ALL SELECT 'Track',COUNT(*),3503,IF(COUNT(*)=3503,'PASS','FAIL') FROM Track
UNION ALL SELECT 'Invoice',COUNT(*),412,IF(COUNT(*)=412,'PASS','FAIL') FROM Invoice
UNION ALL SELECT 'InvoiceLine',COUNT(*),2240,IF(COUNT(*)=2240,'PASS','FAIL') FROM InvoiceLine;
SELECT 'orphan_albums' AS check_name,COUNT(*) AS actual,IF(COUNT(*)=0,'PASS','FAIL') AS result
FROM Album a LEFT JOIN Artist ar ON ar.ArtistId=a.ArtistId WHERE ar.ArtistId IS NULL;
