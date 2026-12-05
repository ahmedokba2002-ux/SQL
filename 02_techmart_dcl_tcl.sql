-- TechMart: access control (DCL) and transactions (TCL)
-- Runs against TechMart_products and TechMart_orders, created by 00_techmart_tables.sql.
-- Needs rights to create logins: ALTER ANY LOGIN or sysadmin.

USE TechMart;
GO

-- Logins and database users.
-- Set your own passwords before running. CREATE LOGIN needs a literal, not a variable.
CREATE LOGIN clerk_jimmy WITH PASSWORD = '<choose-a-strong-password>';
CREATE LOGIN auditor_sara WITH PASSWORD = '<choose-a-strong-password>';
GO

CREATE USER clerk_jimmy FOR LOGIN clerk_jimmy;
CREATE USER auditor_sara FOR LOGIN auditor_sara;
GO

-- Granting limited inventory rights: the clerk reads products and may change stock levels only.
GRANT SELECT ON TechMart_products TO clerk_jimmy;
GRANT UPDATE (stock_quantity) ON TechMart_products TO clerk_jimmy;

-- The auditor reads both tables and changes nothing.
GRANT SELECT ON TechMart_products TO auditor_sara;
GRANT SELECT ON TechMart_orders TO auditor_sara;

-- Take the clerk's stock update right back.
REVOKE UPDATE (stock_quantity) ON TechMart_products FROM clerk_jimmy;
GO

-- Transaction 1: decrement stock and insert the matching order as one unit.
BEGIN TRANSACTION;

UPDATE TechMart_products
SET stock_quantity = stock_quantity - 1
WHERE product_id = 3;

INSERT INTO TechMart_orders (Order_ID, Customer_ID, Amount, status)
VALUES (5005, 101, 89.50, 'Completed');

COMMIT TRANSACTION;
GO

-- Transaction 2: rolled back, so the DELETE never takes effect.
BEGIN TRANSACTION;

DELETE FROM TechMart_orders;

ROLLBACK TRANSACTION;
GO

-- Transaction 3: SAVEPOINT as a safety net.
-- The stock update is kept; the category change is rolled back to the savepoint.
BEGIN TRANSACTION;

UPDATE TechMart_products
SET stock_quantity = 30
WHERE product_id = 1;

SAVE TRANSACTION stock_updated;

UPDATE TechMart_products
SET category = 'Super Premium Laptops'
WHERE product_id = 1;

ROLLBACK TRANSACTION stock_updated;

COMMIT TRANSACTION;
GO

/* Task 7: the security isolation question.

No. Another database administrator generally cannot see that clerk_jimmy has the
SELECT permission yet, because the GRANT is still inside an active transaction and
has not been committed. The permission becomes visible to other sessions after COMMIT.
*/
