-- TechMart: the tables the access-control and transaction script runs against.
-- Creates the database if it does not exist, then the two tables with seed rows.

IF DB_ID('TechMart') IS NULL
    CREATE DATABASE TechMart;
GO

USE TechMart;
GO

CREATE TABLE TechMart_products
(
    product_id      INT           NOT NULL PRIMARY KEY,
    product_name    VARCHAR(150)  NOT NULL,
    category        VARCHAR(100)  NOT NULL,
    unit_price      DECIMAL(9,2)  NOT NULL,
    stock_quantity  INT           NOT NULL DEFAULT 0
);
GO

CREATE TABLE TechMart_orders
(
    Order_ID     INT           NOT NULL PRIMARY KEY,
    Customer_ID  INT           NOT NULL,
    Amount       DECIMAL(9,2)  NOT NULL,
    status       VARCHAR(30)   NOT NULL
);
GO

-- Seed rows so the updates and inserts in the transaction script have targets.
INSERT INTO TechMart_products (product_id, product_name, category, unit_price, stock_quantity)
VALUES
    (1, 'Ultrabook 14', 'Laptops', 1299.00, 8),
    (2, 'Wireless Mouse', 'Accessories', 24.99, 40),
    (3, '27-inch Monitor', 'Displays', 349.00, 15);

INSERT INTO TechMart_orders (Order_ID, Customer_ID, Amount, status)
VALUES
    (5001, 101, 1299.00, 'Completed'),
    (5002, 102, 24.99, 'Completed');
GO
