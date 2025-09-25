-- 1. Total Sales by Branch
SELECT Branch, SUM(Sales) AS Total_Sales
FROM supermarket_db.`supermarket analysis`
GROUP BY Branch
ORDER BY Total_Sales DESC;

-- 2. Total Sales by City
SELECT City, SUM(Sales) AS Total_Sales
FROM supermarket_db.`supermarket analysis`
GROUP BY City
ORDER BY Total_Sales DESC;

-- 3. Average Rating by Branch
SELECT Branch, AVG(Rating) AS Avg_Rating
FROM supermarket_db.`supermarket analysis`
GROUP BY Branch;

-- 4. Most Profitable Product Line
SELECT `Product line`, SUM(`gross income`) AS Total_Profit
FROM supermarket_db.`supermarket analysis`
GROUP BY `Product line`
ORDER BY Total_Profit DESC
LIMIT 1;

-- 5. Sales by Customer Type
SELECT `Customer type`, SUM(Sales) AS Total_Sales, AVG(Rating) AS Avg_Rating
FROM supermarket_db.`supermarket analysis`
GROUP BY `Customer type`;

-- 6. Gender-based Spending
SELECT Gender, AVG(Sales) AS Avg_Spending
FROM supermarket_db.`supermarket analysis`
GROUP BY Gender;

-- 7. Payment Method Distribution
SELECT Payment, COUNT(*) AS Transactions, SUM(Sales) AS Total_Sales
FROM supermarket_db.`supermarket analysis`
GROUP BY Payment
ORDER BY Transactions DESC;

-- 8. Monthly Sales Trend
SELECT 
    DATE_FORMAT(STR_TO_DATE(Date, '%m/%d/%Y'), '%Y-%m') AS Month,
    SUM(Sales) AS Total_Sales
FROM supermarket_db.`supermarket analysis`
GROUP BY Month
ORDER BY Month;

ALTER TABLE supermarket_db.`supermarket analysis`
CHANGE COLUMN `ï»¿Invoice ID` Invoice_ID VARCHAR(30);

-- 9. Top 5 Highest Spending Custome
SELECT Invoice_ID, `Customer type`, Gender, Sales
FROM supermarket_db.`supermarket analysis`
ORDER BY Sales DESC
LIMIT 5;


-- 10. Average Gross Margin by Branch
SELECT Branch, AVG(`gross margin percentage`) AS Avg_Gross_Margin
FROM supermarket_db.`supermarket analysis`
GROUP BY Branch;