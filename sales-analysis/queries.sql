-- 1. What are the total sales, average sales per order, and total number of orders?
SELECT 
    SUM(sales) AS Total_Sales,
    SUM(Sales) / COUNT(DISTINCT Order_ID) AS Average_Sales_Per_Order,
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM
    superstore
;
-- 2. Which product category generates the highest sales?
SELECT 
    Category, SUM(sales) AS Total_Sales
FROM
    superstore
GROUP BY Category
ORDER BY SUM(sales) DESC
LIMIT 1; 
-- 3. What are the top 10 products based on total sales?
SELECT 
    Product_ID, SUM(sales) Top_10_Products
FROM
    superstore
GROUP BY Product_ID
ORDER BY SUM(sales) DESC
LIMIT 10;
-- 4. Which region generates the highest sales?
SELECT 
    Region, SUM(sales) AS Total_Sales
FROM
    superstore
GROUP BY Region
ORDER BY SUM(sales) DESC
LIMIT 1;
-- 5. Which customer segment contributes the most to total sales?
SELECT 
    Segment, SUM(sales) AS Total_Sales
FROM
    superstore
GROUP BY Segment
ORDER BY SUM(sales) DESC
LIMIT 1;
-- 6. Who are the top 10 customers based on total sales?
SELECT 
    Customer_ID, Customer_Name, SUM(sales) AS Total_Sales
FROM
    superstore
GROUP BY Customer_ID , Customer_Name
ORDER BY SUM(sales) DESC
LIMIT 10;
-- 7. Which year and month recorded the highest sales?
SELECT 
    YEAR(STR_TO_DATE(Order_Date, '%d/%m/%Y')) AS Order_Year,
    MONTH(STR_TO_DATE(Order_Date, '%d/%m/%Y')) AS Order_Month,
    SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Order_Year, Order_Month
ORDER BY Total_Sales DESC;
-- 8. Which sub-category generates the highest sales within each product category?
WITH sub_sales AS (
    SELECT Category, Sub_Category, SUM(Sales) AS Total_Sales
    FROM superstore
    GROUP BY Category, Sub_Category
),
ranked AS (
    SELECT Category, Sub_Category, Total_Sales,
           RANK() OVER (PARTITION BY Category ORDER BY Total_Sales DESC) AS rnk
    FROM sub_sales
)
SELECT Category, Sub_Category, Total_Sales
FROM ranked
WHERE rnk = 1;
-- 9. What is the average shipping duration for each shipping mode?
SELECT 
    Ship_Mode,
    ROUND(AVG(DATEDIFF(STR_TO_DATE(Ship_Date, '%d/%m/%Y'),
                       STR_TO_DATE(Order_Date, '%d/%m/%Y'))), 2) AS Avg_Shipping_Days
FROM superstore
GROUP BY Ship_Mode
ORDER BY Avg_Shipping_Days;
-- 10. Which 10 states contribute the most to overall sales?
SELECT State, SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY State
ORDER BY Total_Sales DESC
LIMIT 10;
