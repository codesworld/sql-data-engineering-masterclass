# Worked answers

Run [setup.sql](setup.sql) once in a fresh session before trying individual snippets. The [batch](solutions.sql) includes its own setup.

## 1. Create a unique required SKU and insert A1

```sql
CREATE TEMPORARY TABLE lab12_sku(sku VARCHAR(20) NOT NULL UNIQUE);
INSERT INTO lab12_sku VALUES('A1');
SELECT *
FROM lab12_sku;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
A1
```

Uniqueness and presence are separate rules.

## 2. Add a default status to a temporary table and inspect one insert

```sql
CREATE TEMPORARY TABLE lab12_order(id INT PRIMARY KEY);
ALTER TABLE lab12_order ADD state VARCHAR(12) DEFAULT 'new';
INSERT INTO lab12_order(id) VALUES(1);
SELECT *
FROM lab12_order;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
1  |  new
```

Omitting the status applies its default.

## 3. Copy product IDs into a temporary table and delete only its smallest ID

```sql
CREATE TEMPORARY TABLE lab12_copy AS SELECT id
FROM products;
DELETE
FROM lab12_copy
ORDER BY id
LIMIT 1;
SELECT MIN(id)
FROM lab12_copy;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
3
```

CREATE AS SELECT does not preserve all source constraints.

## 4. Find declared foreign keys on orders

```sql
SELECT column_name,referenced_table_name
FROM information_schema.key_column_usage
WHERE table_schema='northwind' AND table_name='orders' AND referenced_table_name IS NOT NULL
ORDER BY column_name;
```

**MySQL 8.0.40 sample** · first four rows at most, in SELECT column order.

```text
customer_id  |  customers
employee_id  |  employees
shipper_id  |  shippers
status_id  |  orders_status
```

Metadata confirms the deployed relationships.
