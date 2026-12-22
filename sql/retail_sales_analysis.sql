-- USE retail_sales_analysis;
-- LOAD DATA LOCAL INFILE 'E:/Retail_Sales_Analysis/data/Cleaned_Retail_Sales.csv'
-- INTO TABLE retail_sales
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\r\n'
-- IGNORE 1 ROWS
-- (
    -- `Row ID`,
    -- `Order ID`,
    -- `Order Date`,
    -- `Ship Date`,
    -- `Ship Mode`,
    -- `Customer ID`,
    -- `Customer Name`,
    -- `Segment`,
    -- `Country/Region`,
    -- `City`,
    -- `State/Province`,
    -- `Postal Code`,
    -- `Region`,
    -- `Product ID`,
    -- `Category`,
    -- `Sub-Category`,
    -- `Product Name`,
    -- `Sales`,
    -- `Quantity`,
   -- `Discount`,
    -- `Profit`
-- );
-- SELECT COUNT(*) AS Total_Records
-- FROM retail_sales;
-- SELECT *
-- FROM retail_sales
-- LIMIT 5;
-- SELECT
 --   SUM(Sales) AS Total_Sales
-- FROM retail_sales;
-- SELECT
--    SUM(Profit) AS Total_Profit
-- FROM retail_sales;
-- SELECT
 --   COUNT(DISTINCT `Order ID`) AS Total_Orders
-- FROM retail_sales;
-- SELECT
--    COUNT(DISTINCT `Customer ID`) AS Total_Customers
-- FROM retail_sales;
-- SELECT
--    COUNT(DISTINCT `Product ID`) AS Total_Products
-- FROM retail_sales;
SELECT
    ROUND(AVG(Sales), 2) AS Average_Sales
FROM retail_sales;
SELECT
    ROUND(AVG(Profit), 2) AS Average_Profit
FROM retail_sales;
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales
GROUP BY Category
ORDER BY Total_Sales DESC;
SELECT
    Category,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM retail_sales
GROUP BY Category
ORDER BY Total_Profit DESC;
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales
GROUP BY Region
ORDER BY Total_Sales DESC;
SELECT
    Region,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM retail_sales
GROUP BY Region
ORDER BY Total_Profit DESC;
SELECT
    Segment,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales
GROUP BY Segment
ORDER BY Total_Sales DESC;
SELECT
    Segment,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM retail_sales
GROUP BY Segment
ORDER BY Total_Profit DESC;
SELECT
    `Sub-Category`,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales
GROUP BY `Sub-Category`
ORDER BY Total_Sales DESC;
SELECT
    `Sub-Category`,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM retail_sales
GROUP BY `Sub-Category`
ORDER BY Total_Profit DESC;
SELECT
    `Product Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT
    `Product Name`,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM retail_sales
GROUP BY `Product Name`
ORDER BY Total_Profit DESC
LIMIT 10;
SELECT
    `Customer ID`,
    `Customer Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales
GROUP BY `Customer ID`, `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT
    DATE_FORMAT(`Order Date`, '%Y-%m') AS Order_Month,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales
GROUP BY DATE_FORMAT(`Order Date`, '%Y-%m')
ORDER BY Order_Month;
SELECT
    DATE_FORMAT(`Order Date`, '%Y-%m') AS Order_Month,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM retail_sales
GROUP BY DATE_FORMAT(`Order Date`, '%Y-%m')
ORDER BY Order_Month;
SELECT
    YEAR(`Order Date`) AS Order_Year,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM retail_sales
GROUP BY YEAR(`Order Date`)
ORDER BY Order_Year;
SELECT
    Category,
    ROUND(AVG(Discount) * 100, 2) AS Average_Discount_Percentage
FROM retail_sales
GROUP BY Category
ORDER BY Average_Discount_Percentage DESC;
SELECT
    Category,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS Profit_Margin_Percentage
FROM retail_sales
GROUP BY Category
ORDER BY Profit_Margin_Percentage DESC;
SELECT
    `Ship Mode`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM retail_sales
GROUP BY `Ship Mode`
ORDER BY Total_Sales DESC;
SELECT
    Category,
    SUM(Quantity) AS Total_Quantity_Sold
FROM retail_sales
GROUP BY Category
ORDER BY Total_Quantity_Sold DESC;
SELECT
    ROUND(
        (
            COUNT(*) * SUM(Discount * Profit)
            - SUM(Discount) * SUM(Profit)
        ) /
        NULLIF(
            SQRT(
                (
                    COUNT(*) * SUM(Discount * Discount)
                    - POW(SUM(Discount), 2)
                ) *
                (
                    COUNT(*) * SUM(Profit * Profit)
                    - POW(SUM(Profit), 2)
                )
            ),
            0
        ),
        6
    ) AS Discount_Profit_Correlation
FROM retail_sales;
