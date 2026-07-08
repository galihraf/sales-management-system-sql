CREATE VIEW vw_UnorderedProducts AS
SELECT 
    P.ProductID, 
    P.ProductName, 
    P.PricePerUnit
FROM Product P
WHERE NOT EXISTS (
    SELECT 1 
    FROM T_Order O 
    WHERE O.ProductID = P.ProductID
);

SELECT * FROM vw_UnorderedProducts;p
