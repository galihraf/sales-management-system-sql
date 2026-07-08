CREATE FUNCTION fn_ProductRevenue (@ProductID INT)
RETURNS DECIMAL(18, 2)
AS
BEGIN
    DECLARE @TotalRevenue DECIMAL(18, 2);

    SELECT @TotalRevenue = SUM(TotalPrice)
    FROM T_Order
    WHERE ProductID = @ProductID;

    RETURN ISNULL(@TotalRevenue, 0);
END;

SELECT dbo.fn_ProductRevenue(1) AS TotalRevenue;

SELECT 
    P.ProductName,
    dbo.fn_TotalOrdersByProduct(P.ProductID) AS TotalOrders,
    dbo.fn_ProductRevenue(P.ProductID) AS TotalRevenue
FROM Product P;
