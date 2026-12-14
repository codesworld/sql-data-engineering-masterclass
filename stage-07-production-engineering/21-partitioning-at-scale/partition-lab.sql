-- Use a new scratch schema, not the source schema. Stop on name collision.
CREATE TABLE course21_sales (
 id INT NOT NULL, sold DATE NOT NULL, PRIMARY KEY(id,sold)
) PARTITION BY RANGE COLUMNS(sold) (
 PARTITION before_2024 VALUES LESS THAN ('2024-01-01'),
 PARTITION y2024 VALUES LESS THAN ('2025-01-01'),
 PARTITION later VALUES LESS THAN (MAXVALUE)
);
INSERT INTO course21_sales VALUES (1,'2023-01-01'),(2,'2024-04-01'),(3,'2025-01-01');
EXPLAIN SELECT * FROM course21_sales WHERE sold>='2024-01-01' AND sold<'2025-01-01';
-- Expect only y2024 in the partitions field. Compare with the unfiltered scan.
EXPLAIN SELECT * FROM course21_sales;
