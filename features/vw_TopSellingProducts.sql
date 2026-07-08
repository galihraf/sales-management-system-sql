CREATE VIEW vw_TopSellingProducts AS
SELECT 
    P.ProductID, 
    P.ProductName, 
    SUM(O.Quantity) AS TotalQuantitySold, 
    SUM(O.TotalPrice) AS TotalRevenue
FROM T_Order O
JOIN Product P ON O.ProductID = P.ProductID
GROUP BY P.ProductID, P.ProductName;

SELECT * FROM vw_TopSellingProducts;