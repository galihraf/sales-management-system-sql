-- Stored Procedure untuk Insert Location
CREATE PROCEDURE sp_InsertLocation
    @ZipCode INT,
    @State VARCHAR(20),
    @City VARCHAR(20)
AS
BEGIN
    INSERT INTO Location (ZipCode, State, City)
    VALUES (@ZipCode, @State, @City);
END;


-- Stored Procedure untuk Insert Customer
CREATE PROCEDURE sp_InsertCustomer
    @CustomerID INT,
    @CustomerFirstName VARCHAR(20),
    @CustomerLastName VARCHAR(20),
    @PhoneNumber VARCHAR(13),
    @Email VARCHAR(30),
    @Address VARCHAR(255),
    @ZipCode INT
AS
BEGIN
    INSERT INTO Customer (CustomerID, CustomerFirstName, CustomerLastName, PhoneNumber, Email, Address, ZipCode)
    VALUES (@CustomerID, @CustomerFirstName, @CustomerLastName, @PhoneNumber, @Email, @Address, @ZipCode);
END;


-- Stored Procedure untuk Insert Warehouse
CREATE PROCEDURE sp_InsertWarehouse
    @WarehouseID INT,
    @WarehouseLocation VARCHAR(20)
AS
BEGIN
    INSERT INTO Warehouse (WarehouseID, WarehouseLocation)
    VALUES (@WarehouseID, @WarehouseLocation);
END;


-- Stored Procedure untuk Insert Shipping
CREATE PROCEDURE sp_InsertShipping
    @ShipmentID INT,
    @ShipmentAddress VARCHAR(255),
    @ShipmentDate DATE,
    @WarehouseID INT
AS
BEGIN
    INSERT INTO Shipping (ShipmentID, ShipmentAddress, ShipmentDate, WarehouseID)
    VALUES (@ShipmentID, @ShipmentAddress, @ShipmentDate, @WarehouseID);
END;


-- Stored Procedure untuk Insert Category
CREATE PROCEDURE sp_InsertCategory
    @CategoryID INT,
    @CategoryName VARCHAR(20)
AS
BEGIN
    INSERT INTO Category (CategoryID, CategoryName)
    VALUES (@CategoryID, @CategoryName);
END;


-- Stored Procedure untuk Insert Product
CREATE PROCEDURE sp_InsertProduct
    @ProductID INT,
    @ProductName VARCHAR(30),
    @CategoryID INT,
    @ProductDescription VARCHAR(100),
    @PricePerUnit DECIMAL(8,0)
AS
BEGIN
    INSERT INTO Product (ProductID, ProductName, CategoryID, ProductDescription, PricePerUnit)
    VALUES (@ProductID, @ProductName, @CategoryID, @ProductDescription, @PricePerUnit);
END;


-- Stored Procedure untuk Insert Sales Rep
CREATE PROCEDURE sp_InsertSalesRep
    @SalesRepID INT,
    @SalesRepFirstName VARCHAR(20),
    @SalesRepLastName VARCHAR(20),
    @SalesRepEmail VARCHAR(30)
AS
BEGIN
    INSERT INTO SalesRep (SalesRepID, SalesRepFirstName, SalesRepLastName, SalesRepEmail)
    VALUES (@SalesRepID, @SalesRepFirstName, @SalesRepLastName, @SalesRepEmail);
END;


-- Stored Procedure untuk Insert Order
CREATE PROCEDURE sp_InsertOrder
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
    INSERT INTO T_Order (OrderID, ProductID, CustomerID, OrderDate, Quantity, TotalPrice, SalesRepID, ShipmentID)
    VALUES (@OrderID, @ProductID, @CustomerID, @OrderDate, @Quantity, @TotalPrice, @SalesRepID, @ShipmentID);
END;


-- Stored Procedure untuk Insert Transaction
CREATE PROCEDURE sp_InsertTransaction
    @TransactionID INT,
    @OrderID INT,
    @PaymentMethod VARCHAR(20),
    @PaymentStatus VARCHAR(10),
    @Discount DECIMAL(3,2)
AS
BEGIN
    INSERT INTO T_Transaction (TransactionID, OrderID, PaymentMethod, PaymentStatus, Discount)
    VALUES (@TransactionID, @OrderID, @PaymentMethod, @PaymentStatus, @Discount);
END;
