# SQL Case Studies: Smart Home and TechMart

Two SQL Server exercises from my data analysis training. Between them they cover the parts of SQL that come up in analyst work: designing tables, changing them safely, controlling who can read or change what, and grouping changes into transactions.

## 1. Smart Home: DDL and DML
File: `01_smart_home_ddl_dml.sql`

Builds a small product database for a smart home retailer and runs through the definition and manipulation basics:

- creates the `smart_home` database with explicit data and log files (50 MB initial, 500 MB max, 10 MB growth)
- creates a `smart_home` schema and the `Smart_Home_Products` table: item id, item name, brand, unit price, quantity
- `ALTER TABLE` to add a `voice_controlled` column
- `sp_rename` to rename `retail_price` to `unit_price`
- `INSERT`, then `UPDATE ... WHERE` on a single brand, then `DELETE ... WHERE` on a single item

The closing comments explain when to use `TRUNCATE TABLE` versus `DROP TABLE`.

## 2. TechMart: access control and transactions
Files: `00_techmart_tables.sql`, `02_techmart_dcl_tcl.sql`

The first script creates the `TechMart` database and the two tables the second one runs against, with a few seed rows. The second script then covers access control and transactions:

- creates two logins and their database users: `clerk_jimmy` (inventory clerk) and `auditor_sara` (read-only auditor)
- `GRANT SELECT` on products to both, `GRANT UPDATE (stock_quantity)` to the clerk only, `GRANT SELECT` on orders to the auditor only, then `REVOKE` the clerk's update right
- a transaction that decrements stock and inserts an order, committed as one unit
- a transaction rolled back after a `DELETE`, showing the delete never took effect
- a `SAVE TRANSACTION` savepoint: one update kept, a second update rolled back to the savepoint, then committed
- a written answer to the exercise's last question: why another administrator cannot see a permission granted inside an uncommitted transaction

## How to run
1. Open SQL Server Management Studio and connect to an instance where you can create databases.
2. Run `00_techmart_tables.sql`. It creates the `TechMart` database, both tables and some seed rows.
3. Run `01_smart_home_ddl_dml.sql`. It creates the `smart_home` database and its table.
4. Run `02_techmart_dcl_tcl.sql`. Set your own passwords in the two `CREATE LOGIN` statements first; they need `ALTER ANY LOGIN` or sysadmin rights.

The file names are left to SQL Server's default data directory, so the scripts run on any machine. Everything is plain T-SQL, no dependencies beyond SQL Server.
