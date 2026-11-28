
USE blinkit_analysis;

-- 1. Top 10 Best Selling Items
SELECT
    `Item Identifier`,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM blinkit_sales
GROUP BY `Item Identifier`
ORDER BY Total_Sales DESC
LIMIT 10;

-- 2. Outlet Performance
SELECT
    `Outlet Identifier`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(AVG(Rating), 2) AS Average_Rating
FROM blinkit_sales
GROUP BY `Outlet Identifier`
ORDER BY Total_Sales DESC;

-- 3. Sales by Establishment Year
SELECT
    `Outlet Establishment Year`,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM blinkit_sales
GROUP BY `Outlet Establishment Year`
ORDER BY `Outlet Establishment Year`;

-- 4. Sales by Fat Content
SELECT
    `Item Fat Content`,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM blinkit_sales
GROUP BY `Item Fat Content`
ORDER BY Total_Sales DESC;

-- 5. Sales by Outlet Size
SELECT
    `Outlet Size`,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM blinkit_sales
GROUP BY `Outlet Size`
ORDER BY Total_Sales DESC;

-- 6. Highest Rated Item Types
SELECT
    `Item Type`,
    ROUND(AVG(Rating), 2) AS Average_Rating
FROM blinkit_sales
GROUP BY `Item Type`
ORDER BY Average_Rating DESC;

-- 7. Outlet Type and Location Performance
SELECT
    `Outlet Type`,
    `Outlet Location Type`,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM blinkit_sales
GROUP BY `Outlet Type`, `Outlet Location Type`
ORDER BY Total_Sales DESC;


-- 8. Percentage of Sales by Item Type
SELECT 
    `Item Type`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Sales) * 100.0 / (SELECT SUM(Sales) FROM blinkit_sales), 2) AS Sales_Percentage
FROM blinkit_sales
GROUP BY `Item Type`
ORDER BY Total_Sales DESC;

-- 9. Fat Content Sales Breakdown by Outlet Tier
SELECT 
    `Outlet Location Type`,
    ROUND(SUM(CASE WHEN `Item Fat Content` = 'Low Fat' THEN Sales ELSE 0 END), 2) AS Low_Fat_Sales,
    ROUND(SUM(CASE WHEN `Item Fat Content` = 'Regular' THEN Sales ELSE 0 END), 2) AS Regular_Sales,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM blinkit_sales
GROUP BY `Outlet Location Type`
ORDER BY `Outlet Location Type`;

-- 10. Top 3 Item Categories per Outlet Location Tier
WITH RankedCategories AS (
    SELECT 
        `Outlet Location Type`,
        `Item Type`,
        ROUND(SUM(Sales), 2) AS Total_Sales,
        DENSE_RANK() OVER(PARTITION BY `Outlet Location Type` ORDER BY SUM(Sales) DESC) AS Sales_Rank
    FROM blinkit_sales
    GROUP BY `Outlet Location Type`, `Item Type`
)
SELECT 
    `Outlet Location Type`,
    `Item Type`,
    Total_Sales,
    Sales_Rank
FROM RankedCategories
WHERE Sales_Rank <= 3;