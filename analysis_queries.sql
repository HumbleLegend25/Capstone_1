USE sample_sales;
USE sample_sales;
SELECT 
    'East' AS Territory,
    SUM(s.Sale_Amount) AS Total_Revenue,
    MIN(s.Transaction_Date) AS First_Sale,
    MAX(s.Transaction_Date) AS Last_Sale
FROM Store_Sales s
JOIN Stores st ON s.Store_ID = st.Store_ID
WHERE st.Territory = 'East';
USE sample_sales;
SHOW TABLES;
USE sample_sales;
SELECT 
    'East Coast (NY)' AS Region,
    SUM(SalesTotal) AS Total_Revenue,
    MIN(Date) AS First_Sale,
    MAX(Date) AS Last_Sale
FROM online_sales
WHERE ShiptoState = 'NY'; -- Using NY to represent the East Territory
SELECT DISTINCT ShiptoState 
FROM online_sales;
USE sample_sales;
SELECT 
    'East Coast (NY)' AS Region,
    SUM(SalesTotal) AS Total_Revenue,
    MIN(Date) AS First_Sale,
    MAX(Date) AS Last_Sale
FROM online_sales
WHERE ShiptoState = 'New York';
SELECT Date, SalesTotal 
FROM online_sales 
WHERE ShiptoState = 'New York'
ORDER BY Date;


