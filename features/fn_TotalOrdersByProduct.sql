CREATE FUNCTION fn_TotalOrdersByProduct (@ProductID INT)
RETURNS INT
AS
BEGIN
    DECLARE @TotalOrders INT;

    SELECT @TotalOrders = COUNT(*)
    FROM T_Order
    WHERE ProductID = @ProductID;

    RETURN @TotalOrders;
END;

SELECT dbo.fn_TotalOrdersByProduct(1) AS TotalOrders;