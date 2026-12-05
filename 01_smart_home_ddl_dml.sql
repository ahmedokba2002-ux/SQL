-- Smart Home: DDL and DML
-- Builds a product database for a smart home retailer and walks through the data
-- definition and data manipulation basics.
-- Run in SQL Server Management Studio on an instance where you can create databases.

-- Create the database. File names are left to SQL Server's default data directory
-- so the script runs on any machine; the size and growth settings are kept.
CREATE DATABASE smart_home
ON PRIMARY
(
    NAME = smart_home_db,
    SIZE = 50MB,
    MAXSIZE = 500MB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = smart_home_log,
    SIZE = 50MB,
    MAXSIZE = 500MB,
    FILEGROWTH = 10MB
);
GO

USE smart_home;
GO

-- Schema for the application objects.
CREATE SCHEMA smart_home;
GO

-- Products table.
CREATE TABLE smart_home.Smart_Home_Products
(
    item_id         INT           NOT NULL PRIMARY KEY,
    item_name       VARCHAR(150)  NOT NULL,
    brand           VARCHAR(50)   NOT NULL,
    retail_price    DECIMAL(7,2)  NOT NULL,
    quantity        INT           DEFAULT 0
);
GO

-- Add a column for voice assistant support.
ALTER TABLE smart_home.Smart_Home_Products
    ADD voice_controlled VARCHAR(50);
GO

-- Rename retail_price to unit_price.
EXEC sp_rename 'smart_home.Smart_Home_Products.retail_price', 'unit_price', 'COLUMN';
GO

-- Insert one product per brand the UPDATE below targets.
INSERT INTO smart_home.Smart_Home_Products
    (item_id, item_name, brand, unit_price, quantity, voice_controlled)
VALUES
    (103, 'Robotic Vacuum S10', 'Roborock', 499.99, 0, 'NO'),
    (104, 'Smart Thermostat E', 'Nest', 199.00, 12, 'YES');
GO

-- Raise the price of every Nest product by 15.
UPDATE smart_home.Smart_Home_Products
SET unit_price = unit_price + 15
WHERE brand = 'Nest';
GO

-- Remove one product by id.
DELETE FROM smart_home.Smart_Home_Products
WHERE item_id = 103;
GO

-- TRUNCATE TABLE removes every row but keeps the table and its structure.
-- DROP TABLE removes the table itself, structure included.
