CREATE VIEW vw_TotalOrderByCity AS
SELECT 
    L.City, 
    COUNT(O.OrderID) AS TotalOrders, 
    SUM(O.TotalPrice) AS TotalSales
FROM T_Order O
JOIN Customer C ON O.CustomerID = C.CustomerID
JOIN Location L ON C.ZipCode = L.ZipCode
GROUP BY L.City;

SELECT * FROM vw_TotalOrderByCity;