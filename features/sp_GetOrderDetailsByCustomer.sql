CREATE PROCEDURE sp_GetOrderDetailsByCustomer
    @CustomerID INT
AS
BEGIN
    SELECT 
        O.OrderID,  
        P.ProductName, 
        O.Quantity, 
        O.TotalPrice, 
        O.OrderDate
    FROM T_Order O
    JOIN Product P ON O.ProductID = P.ProductID
    WHERE O.CustomerID = @CustomerID;
END;


EXEC sp_GetOrderDetailsByCustomer @CustomerID = 1;