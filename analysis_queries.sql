
-- Reusable analysis queries for the Sales Performance Dashboard

-- 1) Overview KPIs
SELECT
  ROUND(SUM(Sales_Amount),2) AS total_sales,
  SUM(Quantity_Sold)         AS total_quantity,
  ROUND(AVG(Discount),4)     AS avg_discount,
  ROUND(AVG(Unit_Price),2)   AS avg_unit_price
FROM sales;

-- 2) Monthly sales trend
SELECT DATE_FORMAT(Sale_Date, '%Y-%m') AS Month, ROUND(SUM(Sales_Amount),2) AS Total_Sales
FROM sales
GROUP BY Month
ORDER BY Month;

-- 3) Sales by region
SELECT Region, ROUND(SUM(Sales_Amount),2) AS Total_Sales
FROM sales
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 4) Top 10 products by sales
SELECT Product_ID, Product_Category, ROUND(SUM(Sales_Amount),2) AS Total_Sales
FROM sales
GROUP BY Product_ID, Product_Category
ORDER BY Total_Sales DESC
LIMIT 10;

-- 5) Product performance table
SELECT
  Product_ID,
  Product_Category,
  ROUND(SUM(Sales_Amount),2) AS Total_Sales,
  SUM(Quantity_Sold)         AS Total_Quantity,
  ROUND(AVG(Discount),4)     AS Avg_Discount
FROM sales
GROUP BY Product_ID, Product_Category
ORDER BY Total_Sales DESC;

-- 6) Discount bands effectiveness
SELECT
  CASE
    WHEN Discount < 0.05 THEN '0-5%'
    WHEN Discount < 0.10 THEN '5-10%'
    WHEN Discount < 0.20 THEN '10-20%'
    ELSE '20%+'
  END AS Discount_Band,
  ROUND(SUM(Sales_Amount),2) AS Total_Sales,
  SUM(Quantity_Sold)         AS Total_Quantity
FROM sales
GROUP BY Discount_Band
ORDER BY Total_Sales DESC;

-- 7) Region x Category matrix
SELECT Region, Product_Category, ROUND(SUM(Sales_Amount),2) AS Total_Sales
FROM sales
GROUP BY Region, Product_Category
ORDER BY Region, Total_Sales DESC;
