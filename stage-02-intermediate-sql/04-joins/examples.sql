-- Start a fresh MySQL connection for each file.
USE Chinook;

-- 1. Pair albums with artists
-- Album determines the grain because ArtistId identifies one parent.
SELECT a.Title, r.Name
FROM Album a
JOIN Artist r ON r.ArtistId=a.ArtistId
ORDER BY a.AlbumId
LIMIT 5;

-- 2. Keep all customers and count only invoices above 10
-- The threshold belongs in ON. COUNT(*) would count the unmatched placeholder.
SELECT c.CustomerId,COUNT(i.InvoiceId) AS purchases
FROM Customer c
LEFT JOIN Invoice i ON i.CustomerId=c.CustomerId AND i.Total>10
GROUP BY c.CustomerId
ORDER BY c.CustomerId;
