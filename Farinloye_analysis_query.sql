USE sample_sales;
SELECT DISTINCT State 
FROM store_locations 
ORDER BY State;
USE sample_sales;

SELECT
    'East'                         AS Territory,
    SUM(ss.Sale_Amount)            AS Total_Revenue,
    MIN(ss.Transaction_Date)       AS Start_Date,
    MAX(ss.Transaction_Date)       AS End_Date
FROM store_sales ss
JOIN store_locations sl ON ss.Store_ID = sl.StoreId
WHERE sl.State IN (
    'Connecticut', 'Maine', 'Maryland', 
    'Massachusetts', 'New Jersey', 'New York', 
    'South Carolina'
);
SELECT
    DATE_FORMAT(ss.Transaction_Date, '%Y-%m') AS Month,
    SUM(ss.Sale_Amount)                        AS Monthly_Revenue
FROM store_sales ss
JOIN store_locations sl ON ss.Store_ID = sl.StoreId
WHERE sl.State IN (
    'Connecticut', 'Maine', 'Maryland',
    'Massachusetts', 'New Jersey', 'New York',
    'South Carolina'
)
GROUP BY DATE_FORMAT(ss.Transaction_Date, '%Y-%m')
ORDER BY Month;
SELECT
    sl.State,
    SUM(ss.Sale_Amount)   AS State_Revenue
FROM store_sales ss
JOIN store_locations sl ON ss.Store_ID = sl.StoreId
WHERE sl.State IN (
    'Connecticut', 'Maine', 'Maryland',
    'Massachusetts', 'New Jersey', 'New York',
    'South Carolina'
)
GROUP BY sl.State
ORDER BY State_Revenue DESC;
SELECT
    DATE_FORMAT(ss.Transaction_Date, '%Y-%m')  AS Month,
    p.Categoryid                                AS Category,
    COUNT(ss.id)                                AS Num_Transactions,
    ROUND(AVG(ss.Sale_Amount), 2)               AS Avg_Transaction_Size
FROM store_sales ss
JOIN store_locations sl ON ss.Store_ID = sl.StoreId
JOIN products p ON ss.Prod_Num = p.ProdNum
WHERE sl.State IN (
    'Connecticut', 'Maine', 'Maryland',
    'Massachusetts', 'New Jersey', 'New York',
    'South Carolina'
)
GROUP BY DATE_FORMAT(ss.Transaction_Date, '%Y-%m'), p.Categoryid
ORDER BY Month, Num_Transactions DESC;
SELECT
    sl.State,
    sl.StoreId,
    SUM(ss.Sale_Amount)                              AS Total_Sales,
    RANK() OVER (ORDER BY SUM(ss.Sale_Amount) DESC)  AS Sales_Rank
FROM store_sales ss
JOIN store_locations sl ON ss.Store_ID = sl.StoreId
WHERE sl.State IN (
    'Connecticut', 'Maine', 'Maryland',
    'Massachusetts', 'New Jersey', 'New York',
    'South Carolina'
)
GROUP BY sl.State, sl.StoreId
ORDER BY Sales_Rank;
SELECT
    sl.State,
    SUM(ss.Sale_Amount)            AS Total_Revenue,
    COUNT(ss.id)                   AS Total_Transactions,
    ROUND(AVG(ss.Sale_Amount), 2)  AS Avg_Sale
FROM store_sales ss
JOIN store_locations sl ON ss.Store_ID = sl.StoreId
WHERE sl.State IN (
    'Connecticut', 'Maine', 'Maryland',
    'Massachusetts', 'New Jersey', 'New York',
    'South Carolina'
)
GROUP BY sl.State
ORDER BY Total_Revenue ASC;SELECT
    p.Categoryid                AS Category,
    SUM(ss.Sale_Amount)         AS Category_Revenue,
    COUNT(ss.id)                AS Num_Transactions
FROM store_sales ss
JOIN store_locations sl ON ss.Store_ID = sl.StoreId
JOIN products p ON ss.Prod_Num = p.ProdNum
WHERE sl.State IN (
    'Connecticut', 'Maine', 'Maryland',
    'Massachusetts', 'New Jersey', 'New York',
    'South Carolina'
)
GROUP BY p.Categoryid
ORDER BY Category_Revenue DESC;