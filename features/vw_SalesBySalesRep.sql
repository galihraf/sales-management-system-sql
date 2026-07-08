CREATE VIEW vw_SalesBySalesRep AS
SELECT 
    S.SalesRepID, 
    S.SalesRepFirstName + ' ' + S.SalesRepLastName AS SalesRepName, 
    SUM(O.TotalPrice) AS TotalSales
FROM T_Order O
JOIN SalesRep S ON O.SalesRepID = S.SalesRepID
GROUP BY S.SalesRepID, S.SalesRepFirstName, S.SalesRepLastName;

SELECT * FROM vw_SalesBySalesRep;