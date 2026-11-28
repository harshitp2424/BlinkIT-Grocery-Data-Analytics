
USE blinkit_analysis;

-- 1. Total Records
SELECT COUNT(*) AS Total_Records
FROM blinkit_sales;

-- 2. Total Sales
SELECT ROUND(SUM(Sales), 2) AS Total_Sales
FROM blinkit_sales;

-- 3. Average Sales
SELECT ROUND(AVG(Sales), 2) AS Average_Sales
FROM blinkit_sales;

-- 4. Average Rating
SELECT ROUND(AVG(Rating), 2) AS Average_Rating
FROM blinkit_sales;

-- 5. Sales by Item Type
SELECT
    `Item Type`,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM blinkit_sales
GROUP BY `Item Type`
ORDER BY Total_Sales DESC;

-- 6. Sales by Outlet Type
SELECT
    `Outlet Type`,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM blinkit_sales
GROUP BY `Outlet Type`
ORDER BY Total_Sales DESC;

-- 7. Sales by Outlet Location
SELECT
    `Outlet Location Type`,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM blinkit_sales
GROUP BY `Outlet Location Type`
ORDER BY Total_Sales DESC;
