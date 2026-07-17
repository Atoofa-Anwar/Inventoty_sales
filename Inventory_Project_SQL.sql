use inventory_analytics;
select *from inventory_data
limit 10;
##Total_products
select count(distinct `Product ID`)from inventory_data;
##Total_stores
select COUNT(distinct `Store ID`)from inventory_data;
SELECT DISTINCT Category
FROM inventory_data;
select Category,SUM(`Units Sold`) as Total_Sales 
from inventory_data
group by Category
order by Total_Sales desc;
select `Product ID`,SUM(`Units Sold`) as Total_Products_Sales
from inventory_data
group by `Product ID` 
order by Total_Products_Sales desc
limit 10;
select `Product ID`,SUM(`Units Sold`) as Total_Products_Sales
from inventory_data
group by `Product ID` 
order by Total_Products_Sales asc
limit 10;
SELECT
    `Store ID`,
    SUM(`Units Sold`) AS Total_Store_Sales
FROM inventory_data
GROUP BY `Store ID`
ORDER BY Total_Store_Sales DESC;
select Region, SUM(`Units Sold`) as Total_Region_Sales
from inventory_data 
group by Region
order by Total_Region_Sales desc;
SELECT
    `Holiday/Promotion`,
    ROUND(AVG(`Units Sold`),2) AS Avg_Units_Sold
FROM inventory_data
GROUP BY `Holiday/Promotion`;
SELECT
    `Holiday/Promotion`,
    COUNT(*) AS Total_Records
FROM inventory_data
GROUP BY `Holiday/Promotion`;
SELECT
    `Product ID`,
    `Inventory Level`,
    `Demand Forecast`,

    CASE
        WHEN `Inventory Level` < `Demand Forecast`
        THEN 'Reorder Required'

        ELSE 'Sufficient Stock'
    END AS Stock_Status

FROM inventory_data;
SELECT
    CASE
        WHEN `Inventory Level` < `Demand Forecast`
        THEN 'Reorder Required'
        ELSE 'Sufficient Stock'
    END AS Stock_Status,

    COUNT(*) AS Total_Records

FROM inventory_data

GROUP BY Stock_Status;
SELECT
    `Product ID`,
    `Store ID`,
    Category,
    `Inventory Level`,
    `Demand Forecast`,
    (`Demand Forecast` - `Inventory Level`) AS Stock_Gap
FROM inventory_data
WHERE `Inventory Level` < `Demand Forecast`
ORDER BY Stock_Gap DESC
limit 10;
SELECT
    Category,
    COUNT(*) AS Reorder_Products
FROM inventory_data
WHERE `Inventory Level` < `Demand Forecast`
GROUP BY Category
ORDER BY Reorder_Products DESC;
SELECT
    Discount,
    ROUND(AVG(`Units Sold`),2) AS Avg_Units_Sold,
    COUNT(*) AS Records
FROM inventory_data
GROUP BY Discount
ORDER BY Discount;
SELECT
    `Weather Condition`,
    ROUND(AVG(`Units Sold`),2) AS Avg_Units_Sold,
    COUNT(*) AS Records
FROM inventory_data
GROUP BY `Weather Condition`
ORDER BY Avg_Units_Sold DESC;
SELECT
    ROUND(AVG(`Demand Forecast`),2) AS Avg_Forecast,
    ROUND(AVG(`Units Sold`),2) AS Avg_Actual_Sales
    from inventory_data;
    SELECT
    `Product ID`,
    `Store ID`,
    `Demand Forecast`,
    `Units Sold`,
    ROUND((`Demand Forecast` - `Units Sold`),2) AS Forecast_Error
FROM inventory_data
ORDER BY Forecast_Error DESC
LIMIT 10;
SELECT
    `Store ID`,
    SUM(`Units Sold`) AS Total_Sales
FROM inventory_data
GROUP BY `Store ID`
HAVING SUM(`Units Sold`) > 2000000;
SELECT
    `Product ID`,
    SUM(`Units Sold`) AS Total_Sales,

    ROW_NUMBER() OVER(
        ORDER BY SUM(`Units Sold`) DESC
    ) AS Row_Num

FROM inventory_data

GROUP BY `Product ID`;
CREATE VIEW vw_product_sales AS
SELECT
    `Product ID`,
    SUM(`Units Sold`) AS Total_Sales
FROM inventory_data
GROUP BY `Product ID`;
SELECT * 
FROM vw_product_sales;
CREATE VIEW vw_store_sales AS
SELECT
    `Store ID`,
    SUM(`Units Sold`) AS Total_Sales
FROM inventory_data
GROUP BY `Store ID`;
SELECT *
FROM vw_store_sales;
WITH ProductSales AS
(
    SELECT
        `Product ID`,
        SUM(`Units Sold`) AS Total_Sales
    FROM inventory_data
    GROUP BY `Product ID`
)

SELECT *
FROM ProductSales
WHERE Total_Sales > 500000;
SELECT
Category,
SUM(Price * `Units Sold`) AS Total_Revenue
FROM inventory_data
GROUP BY Category
ORDER BY Total_Revenue DESC;

-- Revenueby Region

SELECT
Region,
SUM(Price * `Units Sold`) AS Total_Revenue
FROM inventory_data
GROUP BY Region
ORDER BY Total_Revenue DESC;

-- Top 10 Revenue products
SELECT
`Product ID`,
SUM(Price * `Units Sold`) AS Revenue
FROM inventory_data
GROUP BY `Product ID`
ORDER BY Revenue DESC
LIMIT 10;

-- Weather vs revenue
SELECT
`Weather Condition`,
SUM(Price * `Units Sold`) AS Revenue
FROM inventory_data
GROUP BY `Weather Condition`
ORDER BY Revenue DESC;
-- Discount vs Revenue
SELECT
Discount,
SUM(Price * `Units Sold`) AS Revenue
FROM inventory_data
GROUP BY Discount
ORDER BY Discount;