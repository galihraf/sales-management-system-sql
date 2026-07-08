-- View untuk Select tabel Location
CREATE VIEW vw_Location AS
SELECT 
    ZipCode, 
    State, 
    City
FROM Location;


-- View untuk Select tabel Customer
CREATE VIEW vw_Customer AS
SELECT 
    CustomerID, 
    CustomerFirstName, 
    CustomerLastName, 
    PhoneNumber, 
    Email, 
    Address, 
    ZipCode
FROM Customer;


-- View untuk Select tabel Warehouse
CREATE VIEW vw_Warehouse AS
SELECT 
    WarehouseID, 
    WarehouseLocation
FROM Warehouse;


-- View untuk Select tabel Shipping
CREATE VIEW vw_Shipping AS
SELECT 
    ShipmentID, 
    ShipmentAddress, 
    ShipmentDate, 
    WarehouseID
FROM Shipping;


-- View untuk Select tabel Category
CREATE VIEW vw_Category AS
SELECT 
    CategoryID, 
    CategoryName
FROM Category;


-- View untuk Select tabel Product
CREATE VIEW vw_Product AS
SELECT 
    ProductID, 
    ProductName, 
    CategoryID, 
    ProductDescription, 
    PricePerUnit
FROM Product;


-- View untuk Select tabel Sales Rep
CREATE VIEW vw_SalesRep AS
SELECT 
    SalesRepID, 
    SalesRepFirstName, 
    SalesRepLastName, 
    SalesRepEmail
FROM SalesRep;


-- View untuk Select tabel Order
CREATE VIEW vw_Order AS
SELECT 
    OrderID, 
    ProductID, 
    CustomerID, 
    OrderDate, 
    Quantity, 
    TotalPrice, 
    SalesRepID, 
    ShipmentID
FROM T_Order;


-- View untuk Select tabel Transaction
CREATE VIEW vw_Transaction AS
SELECT 
    TransactionID, 
    OrderID, 
    PaymentMethod, 
    PaymentStatus, 
    Discount
FROM T_Transaction;
