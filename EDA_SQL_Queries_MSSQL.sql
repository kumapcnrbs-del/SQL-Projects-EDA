
/* EDA_SQL_Queries_MSSQL.sql
   Exploratory Data Analysis queries for MS SQL Server
   Dataset table: RetailSales
*/

-- 1. Data overview
SELECT 
    COUNT(*) AS total_records,
    COUNT(DISTINCT CustomerID) AS unique_customers,
    COUNT(DISTINCT StockCode) AS unique_products
FROM RetailSales;

-- 2. Monthly revenue trend
SELECT 
    FORMAT(InvoiceDate, 'yyyy-MM') AS Month,
    SUM(Quantity * UnitPrice) AS TotalRevenue
FROM RetailSales
GROUP BY FORMAT(InvoiceDate, 'yyyy-MM')
ORDER BY Month;

-- 3. Top 10 selling products
SELECT TOP 10 
    Description,
    SUM(Quantity) AS TotalSold
FROM RetailSales
GROUP BY Description
ORDER BY TotalSold DESC;

-- 4. Top 10 revenue generating customers
SELECT TOP 10 
    CustomerID,
    SUM(Quantity * UnitPrice) AS TotalSpent
FROM RetailSales
GROUP BY CustomerID
ORDER BY TotalSpent DESC;

-- 5. Country-wise sales distribution
SELECT 
    Country,
    SUM(Quantity * UnitPrice) AS TotalSales
FROM RetailSales
GROUP BY Country
ORDER BY TotalSales DESC;

-- 6. Data quality checks: negative or zero quantity and unitprice
SELECT *
FROM RetailSales
WHERE Quantity <= 0 OR UnitPrice <= 0;

-- 7. Average order value per customer
SELECT CustomerID, AVG(Quantity * UnitPrice) AS AvgOrderValue
FROM RetailSales
GROUP BY CustomerID
ORDER BY AvgOrderValue DESC;

-- 8. Repeat purchase count (customers with >1 distinct InvoiceNo)
SELECT CustomerID, COUNT(DISTINCT InvoiceNo) AS OrdersCount
FROM RetailSales
GROUP BY CustomerID
HAVING COUNT(DISTINCT InvoiceNo) > 1
ORDER BY OrdersCount DESC;
