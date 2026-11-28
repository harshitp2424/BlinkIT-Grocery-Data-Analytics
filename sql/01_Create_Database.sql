
-- ==========================================
-- BLINKIT GROCERY ANALYSIS
-- STEP 1: DATABASE CREATION
-- ==========================================

CREATE DATABASE IF NOT EXISTS blinkit_analysis;

USE blinkit_analysis;

-- Create Sales Table

CREATE TABLE IF NOT EXISTS blinkit_sales (
    `Item Fat Content` VARCHAR(30),
    `Item Identifier` VARCHAR(20),
    `Item Type` VARCHAR(50),
    `Outlet Establishment Year` INT,
    `Outlet Identifier` VARCHAR(20),
    `Outlet Location Type` VARCHAR(30),
    `Outlet Size` VARCHAR(30),
    `Outlet Type` VARCHAR(50),
    `Item Visibility` FLOAT,
    `Item Weight` FLOAT,
    `Sales` FLOAT,
    `Rating` FLOAT
);

-- Verify Database and Table

SHOW DATABASES;

USE blinkit_analysis;

SHOW TABLES;

DESCRIBE blinkit_sales;
