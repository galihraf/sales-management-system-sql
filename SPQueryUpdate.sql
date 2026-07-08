-- -- Stored Procedure untuk Update Location
CREATE PROCEDURE sp_UpdateLocation
    @ZipCode INT,
    @State VARCHAR(20),
    @City VARCHAR(20)
AS
BEGIN
    UPDATE Location
    SET State = @State, City = @City
    WHERE ZipCode = @ZipCode;
END;


-- Stored Procedure untuk Insert Customer
CREATE PROCEDURE sp_UpdateCustomer
    @CustomerID INT,
    @CustomerFirstName VARCHAR(20),
    @CustomerLastName VARCHAR(20),
    @PhoneNumber VARCHAR(13),
    @Email VARCHAR(30),
    @Address VARCHAR(255),
    @ZipCode INT
AS
BEGIN
    UPDATE Customer
    SET CustomerFirstName = @CustomerFirstName,
        CustomerLastName = @CustomerLastName,
        PhoneNumber = @PhoneNumber,
        Email = @Email,
        Address = @Address,
        ZipCode = @ZipCode
    WHERE CustomerID = @CustomerID;
END;


-- Stored Procedure untuk Insert Warehouse
CREATE PROCEDURE sp_UpdateWarehouse
    @WarehouseID INT,
    @WarehouseLocation VARCHAR(20)
AS
BEGIN
    UPDATE Warehouse
    SET WarehouseLocation = @WarehouseLocation
    WHERE WarehouseID = @WarehouseID;
END;


-- Stored Procedure untuk Insert Shipping
CREATE PROCEDURE sp_UpdateShipping
    @ShipmentID INT,
    @ShipmentAddress VARCHAR(255),
    @ShipmentDate DATE,
    @WarehouseID INT
AS
BEGIN
    UPDATE Shipping
    SET ShipmentAddress = @ShipmentAddress,
        ShipmentDate = @ShipmentDate,
        WarehouseID = @WarehouseID
    WHERE ShipmentID = @ShipmentID;
END;


-- Stored Procedure untuk Insert Category
CREATE PROCEDURE sp_UpdateCategory
    @CategoryID INT,
    @CategoryName VARCHAR(20)
AS
BEGIN
    UPDATE Category
    SET CategoryName = @CategoryName
    WHERE CategoryID = @CategoryID;
END;


-- Stored Procedure untuk Insert Product
CREATE PROCEDURE sp_UpdateProduct
    @ProductID INT,
    @ProductName VARCHAR(30),
    @CategoryID INT,
    @ProductDescription VARCHAR(100),
    @PricePerUnit DECIMAL(8,0)
AS
BEGIN
    UPDATE Product
    SET ProductName = @ProductName,
        CategoryID = @CategoryID,
        ProductDescription = @ProductDescription,
        PricePerUnit = @PricePerUnit
    WHERE ProductID = @ProductID;
END;


-- Stored Procedure untuk Insert Sales Rep
CREATE PROCEDURE sp_UpdateSalesRep
    @SalesRepID INT,
    @SalesRepFirstName VARCHAR(20),
    @SalesRepLastName VARCHAR(20),
    @SalesRepEmail VARCHAR(30)
AS
BEGIN
    UPDATE SalesRep
    SET SalesRepFirstName = @SalesRepFirstName,
        SalesRepLastName = @SalesRepLastName,
        SalesRepEmail = @SalesRepEmail
    WHERE SalesRepID = @SalesRepID;
END;


-- Stored Procedure untuk Insert Order
CREATE PROCEDURE sp_UpdateOrder
    @OrderID INT,
    @ProductID INT,
    @CustomerID INT,
    @OrderDate DATE,
    @Quantity INT,
    @TotalPrice DECIMAL(10,0),
    @SalesRepID INT,
    @ShipmentID INT
AS
BEGIN
    UPDATE T_Order
    SET ProductID = @ProductID,
        CustomerID = @CustomerID,
        OrderDate = @OrderDate,
        Quantity = @Quantity,
        TotalPrice = @TotalPrice,
        SalesRepID = @SalesRepID,
        ShipmentID = @ShipmentID
    WHERE OrderID = @OrderID;
END;


-- Stored Procedure untuk Insert Transaction
CREATE PROCEDURE sp_UpdateTransaction
    @TransactionID INT,
    @OrderID INT,
    @PaymentMethod VARCHAR(20),
    @PaymentStatus VARCHAR(10),
    @Discount DECIMAL(3,2)
AS
BEGIN
    UPDATE T_Transaction
    SET OrderID = @OrderID,
        PaymentMethod = @PaymentMethod,
        PaymentStatus = @PaymentStatus,
        Discount = @Discount
    WHERE TransactionID = @TransactionID;
END;
