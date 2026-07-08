-- Stored Procedure untuk Delete Location
CREATE PROCEDURE sp_DeleteLocation
    @ZipCode INT
AS
BEGIN
    DELETE FROM Location
    WHERE ZipCode = @ZipCode;
END;


-- Stored Procedure untuk Delete Customer
CREATE PROCEDURE sp_DeleteCustomer
    @CustomerID INT
AS
BEGIN
    DELETE FROM Customer
    WHERE CustomerID = @CustomerID;
END;


-- Stored Procedure untuk Delete Warehouse
CREATE PROCEDURE sp_DeleteWarehouse
    @WarehouseID INT
AS
BEGIN
    DELETE FROM Warehouse
    WHERE WarehouseID = @WarehouseID;
END;


-- Stored Procedure untuk Delete Shipping
CREATE PROCEDURE sp_DeleteShipping
    @ShipmentID INT
AS
BEGIN
    DELETE FROM Shipping
    WHERE ShipmentID = @ShipmentID;
END;


-- Stored Procedure untuk Delete Category
CREATE PROCEDURE sp_DeleteCategory
    @CategoryID INT
AS
BEGIN
    DELETE FROM Category
    WHERE CategoryID = @CategoryID;
END;


-- Stored Procedure untuk Delete Product
CREATE PROCEDURE sp_DeleteProduct
    @ProductID INT
AS
BEGIN
    DELETE FROM Product
    WHERE ProductID = @ProductID;
END;


-- Stored Procedure untuk Delete Sales Rep
CREATE PROCEDURE sp_DeleteSalesRep
    @SalesRepID INT
AS
BEGIN
    DELETE FROM SalesRep
    WHERE SalesRepID = @SalesRepID;
END;


-- Stored Procedure untuk Delete Order
CREATE PROCEDURE sp_DeleteOrder
    @OrderID INT
AS
BEGIN
    DELETE FROM T_Order
    WHERE OrderID = @OrderID;
END;


-- Stored Procedure untuk Delete Transaction
CREATE PROCEDURE sp_DeleteTransaction
    @TransactionID INT
AS
BEGIN
    DELETE FROM T_Transaction
    WHERE TransactionID = @TransactionID;
END;
